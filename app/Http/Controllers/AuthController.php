<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class AuthController extends Controller
{
    //
    public function create(){
        return view('auth.register');
    }

     public function store(Request $request)
    {
        $formData = $request->validate([
            'name' => 'required|max:255',
            'username' => ['required', 'max:255', Rule::unique('users', 'username')],
            'email' => ['required', 'email', Rule::unique('users', 'email')],
            'password' => 'required|min:8'
        ]);
        // Hash the password before saving
        $formData['password'] = bcrypt($formData['password']);
        $user = User::create($formData);
        Auth::login($user);
        return redirect('/')->with('success', 'Welcome Dear ' . $user->name);
    }

    public function login(){
        return view('auth.login');
    }

    public function post_login(){
        $formData=request()->validate([
            'email' => ['required','email','max:255',Rule::exists('users','email')],
            'password' => ['required']
        ]);
        if(Auth::attempt($formData)){
            return redirect('/')->with('success','Welcome back');
        }
        else{
            return redirect('/login')->withErrors([
                'email' => 'Invalid user information'
            ]);
        }
    }

     public function logout(){
        Auth::logout();
        return redirect('/')->with('success','Good bye');

    }

    public function update(Request $request)
{
    $request->validate([
        'username' => 'required|string|max:255',
        'email' => 'required|email|max:255',
        'password' => 'nullable|string|min:6|confirmed', // if using confirmation
        'avatar' => 'nullable|string|max:255', // accept URL string
    ]);

    $user = Auth::user();
    $user->username = $request->username;
    $user->email = $request->email;

    if ($request->filled('password')) {
        $user->password = bcrypt($request->password);
    }

if ($request->filled('avatar')) {
    $user->avatar = $request->avatar; // must be a URL string
}


    $user->save();

    return redirect()->back()->with('success', 'Profile updated successfully!');
}

}

