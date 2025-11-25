function! test_plugin#DisplayTime(...)
    if a:0 > 0 && (a:1 == "d" || a:1 == "t")
        if a:1 == "d"
            echo strftime("%b %d")
        elseif a:1 == "t"
            echo strftime("%H:%M")
        endif
    else
        echo strftime("%b %d %H:%M")
    endif
endfunction
    
" Starts a section for Python 3 code.
python3 << EOF

def helloworld():
    print("hello world")

from google import genai
import sys
# api key is arg 2 (arg[1]), prompt is string of arg 3 (arg[2])

def get_gemini_output(api_key: str, prompt: str):
    if prompt is None:
        print("invalid prompt: prompt is null");
        return None;
    if len(prompt) == 0:
        print("invalid prompt: prompt is empty");
        return None;
    client = genai.Client(api_key=api_key);
    response = client.models.generate_content(
        model="gemini-2.5-flash", 
        contents=prompt
    );
    print(response.text);
# Imports Python modules to be used by the plugin.
# Fetches available definitions for a given word.
EOF
function! test_plugin#HelloWorld()
    python3 helloworld()
endfunction

function! test_plugin#gemini(...)
    echo "a:0 "
    echo a:0
    echo " a:1 "
    echo a:1
    "python3 get_gemini_output(g:gemini_api_key, a:1)
endfunction


