<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Toy;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Auth;

class ToyController extends Controller
{
    // Admin: List all toys
    public function index()
    {
        $toys = Toy::with('category')->get();
        return view('toys.index', compact('toys'));
    }

    // Admin: Show create form
    public function create()
    {
        $categories = Category::all();
        return view('toys.create', compact('categories'));
    }

    // Admin: Store new toy
    public function store(Request $request)
    {
        $request->validate([
            'nama' => 'required|string|max:255',
            'category_id' => 'required|exists:categories,id',
            'deskripsi' => 'nullable|string',
            'harga_sewa' => 'required|numeric|min:0',
            'stok' => 'required|integer|min:0',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',
        ]);

        $data = $request->all();

        if ($request->hasFile('image')) {
            $path = $request->file('image')->store('toys', 'public');
            $data['image'] = $path;
        }

        Toy::create($data);

        $route = Auth::user()->role === 'super_admin' ? 'super_admin.toys' : 'admin.toys';
        return redirect()->route($route)->with('success', 'Mainan berhasil ditambahkan.');
    }

    // Admin: Show edit form
    public function edit(Toy $toy)
    {
        $categories = Category::all();
        return view('toys.edit', compact('toy', 'categories'));
    }

    // Admin: Update toy
    public function update(Request $request, Toy $toy)
    {
        $request->validate([
            'nama' => 'required|string|max:255',
            'category_id' => 'required|exists:categories,id',
            'deskripsi' => 'nullable|string',
            'harga_sewa' => 'required|numeric|min:0',
            'stok' => 'required|integer|min:0',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',
        ]);

        $data = $request->all();

        if ($request->hasFile('image')) {
            if ($toy->image && Storage::disk('public')->exists($toy->image)) {
                Storage::disk('public')->delete($toy->image);
            }
            $path = $request->file('image')->store('toys', 'public');
            $data['image'] = $path;
        }

        $toy->update($data);

        $route = Auth::user()->role === 'super_admin' ? 'super_admin.toys' : 'admin.toys';
        return redirect()->route($route)->with('success', 'Mainan berhasil diperbarui.');
    }

    // Admin: Delete toy
    public function destroy(Toy $toy)
    {
        if ($toy->image && Storage::disk('public')->exists($toy->image)) {
            Storage::disk('public')->delete($toy->image);
        }
        
        $toy->delete();
        $route = Auth::user()->role === 'super_admin' ? 'super_admin.toys' : 'admin.toys';
        return redirect()->route($route)->with('success', 'Mainan berhasil dihapus.');
    }

    // User: Catalog & Search
    public function catalog(Request $request)
    {
        $query = Toy::with('category');

        if ($request->has('search')) {
            $search = $request->input('search');
            $query->where('nama', 'like', "%{$search}%")
                  ->orWhereHas('category', function($q) use ($search) {
                      $q->where('name', 'like', "%{$search}%");
                  });
        }
        
        if ($request->has('category_id') && $request->category_id != '') {
             $query->where('category_id', $request->category_id);
        }

        $toys = $query->get();
        $categories = Category::all();

        return view('catalog.index', compact('toys', 'categories'));
    }
}
