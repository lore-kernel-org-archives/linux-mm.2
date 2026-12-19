Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADF22606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 06:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEqR7ozz
Received: by kanga.kvack.org (Postfix)
	id 074D86B05C8; Sat, 19 Dec 2026 01:41:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04C516B05C9; Sat, 19 Dec 2026 01:41:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA4866B05CA; Sat, 19 Dec 2026 01:41:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 72C6A6B05C8
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 01:41:32 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D7678140BDB
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 06:41:31 +0000 (UTC)
X-FDA: 85559786382.17.420B767
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0B4FE40009
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 06:41:29 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fEqR7ozz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.221.173 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797662490;
	b=NGFn3ifw+h5BRcWVglxedDvigtOX/ketntgWgzwrXdrPeupF53zbHYbtzRUm4cLtQ9S3s4
	bQw0r03S3r+f26Xpaj0Iv/0vBjw2GpxyiP7dY+CYjlWBYJN8Y6QY0ToajqsAZr+1AIZ3Zm
	s4+XhnvKj1KRMXHwxTUK7PUjE/lBLVA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797662490;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CPPku/Tiqqtm1PM/1r/gmqLT3srQWzBdYhH/RsAuLmc=;
	b=6+A1pwjQYknam7HFLtUHuTXx0Cii1ToTXY3pTwJoM+XFUAtOrli03BHYNl6EtuwzLqs+bS
	SJmN9dZe9Vz/6Mabr7mL4t/jfC14HM86FiwXXv8uLwYugxzmKAIYRv9hpKsIO9PeOFBJ6L
	CXJ8hKUc2o+Xa3EZ2CH+2oxeyb6RYNI=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fEqR7ozz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.221.173 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so390785e0c.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662489; x=1798267289; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPPku/Tiqqtm1PM/1r/gmqLT3srQWzBdYhH/RsAuLmc=;
        b=fEqR7ozzgKC+q+WrF3Bch1UNH26gLNUXTwtD7VfZ8AIG6CuCj+U8j633K/IBP3qNt1
         ciAAt00raLs4b36uUpaF4mecXC4joyKNX+1SZWSoNrnY8aKm0LmjUCFcD0EBU9AdmDEh
         kFtVPWh9ymDZNnB8UJS2NecpQYwvXqVKL9b8E4ov3f9OT2AmfhiZwEP89H2w4gQPUOn5
         I0zicjCvrX15B3ZFC9xaBZ9arvL2FO1WXw2Oq4mqbxMAF96rKBPgSqNciaJI0u4t3UA7
         Gzar2tBSplcMgRfPcQtxTL+rnvRHxdlX5XJbArgFCSejFmcLZ8T66YEyq2wtv62emK7v
         kP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662489; x=1798267289;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPPku/Tiqqtm1PM/1r/gmqLT3srQWzBdYhH/RsAuLmc=;
        b=inWPC9cuCbhDawFBtcnuUncyHZwklZul8chuq9lboVWtBZsdD/rDdOI54vBab2O2FN
         MtkXTbdjEnjosJP/jneutZZtwWy5KgqMLD6/hdLaxTUnu9OOoknQxFTk0cWkVGeBaR95
         NV3td3FCoBKW4bz+v43qUXNjCH+VIXZ6+7oPUL/vZKjn1HnOP7ETxVdrg1isF/oQS21n
         zCPLneFERfCVQbMKu8R+hWRLI48CG243TMGcNUXJ6ip7egHZcud8CaVjOTfxDdJTewYA
         EuM1jjaUwduAQqi4po7ssyHc56Mhjq9Y2EH5AXeiQ/39WZFLweYrV0Sr5RYI6pmVNyrt
         KIdQ==
X-Forwarded-Encrypted: i=1; AL+hErG1XqhudokfnulLJAwG1sfetxaR9yYcWjClif/KYJzL93+ql3MGfXEtQJpqbqljst+ZE+DFGdpUQQ==@kvack.org
X-Gm-Message-State: AB4q+uGW9Ga+hPWKgiNqzA70qngmKMWra1LRe4Zqsafpy8id1LRlo5qy
	EzTTP519a0aV4AXrBxj4L4zAiS8bppK3v6eQnvFJT89ykuGDwNgxe0MD
X-Gm-Gg: AZFdTZc1E8Pyz18hqv2cBsDNEnL4/H+CpzYtNuJitS50oiGqJ46o4emY93YOgZJh1ls
	YMJMGn9/qenrFUFRNsaOm16PK16j8tJiDB8NAEtOYoGb/7L/uROo8DdhmdjUfKGoJEAQkAzWJxN
	wl+MGjozYUKlgle8tUZRG7eDs5Q5vIW/kjjResNg42AwaflSCUUIUd0XWI84PIsIm7j5jQrgQM6
	QeVX4HITXUrv0sdrjwAOvHv1trDxc5KEeBYzrn9Ooaw87LRkBRBhZRtIsyWhvXl5EL/hr/mUTSE
	EJMdAFU5EUlSH4nfijNhTsla10VFHmHdDXtmjs6JaHS0FADWaFjktDc00Ur234RIja68zEk8u7N
	5doRocchgCXF9d5AgnJ4bOtW6th4E2I6gBuFF5RfZ9bvR76GAPexkt4NUc1C057AmtEiYggy79o
	KqCYu3DNM9R+fZ+Wcg23+/kf3sRnnpw+0yPN33+DfrJ2NH997+0ZD4W0j2VcDcn4kZDq1qgawwu
	bx+4St5IA7Jwr0y03YEha/cq38dPFwJFBhgidAo0S++zbFTLfLPR7Le0udapNGAxqGVluvxhvRm
	CedrzUchfHrTl2xkHz6JFcg/8JiRLOQfE4Ezq2Zc+wi0hyigDuLSIrKf3U5qZAFs+evbvA/JHW3
	YiYEjOUdt/abqNecJlIQCZtSUqbPfm6AnF+SvJQLIbarVQTru6ue7z9tkR3n5bEHiEuru09TwEn
	OA
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id 71dfb90a1353d-5f1d89592e0mr256580e0c.5.1797662488928;
        Fri, 18 Dec 2026 22:41:28 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm229083e0c.6.2026.12.18.22.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:41:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:41:26 -0800
Message-Id: <DNOI61CZNXJK.1TEZ3CBC97RYO@gmail.com>
Subject: Re: [RFC PATCH bpf-next v3 0/6] memcg_ext: dynamic memory.low
 protection requests
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Hui Zhu" <hui.zhu@linux.dev>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "John Fastabend" <john.fastabend@gmail.com>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "JP
 Kobryn" <jp.kobryn@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Shuah Khan" <shuah@kernel.org>, <davem@davemloft.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "KP Singh" <kpsingh@kernel.org>, "Tao Chen"
 <chen.dylane@linux.dev>, "Mykyta Yatsenko" <yatsenko@meta.com>, "Leon
 Hwang" <leon.hwang@linux.dev>, "Anton Protopopov"
 <a.s.protopopov@gmail.com>, "Amery Hung" <ameryhung@gmail.com>, "Tobias
 Klauser" <tklauser@distanz.ch>, "Eyal Birger" <eyal.birger@gmail.com>,
 "Rong Tao" <rongtao@cestc.cn>, "Hao Luo" <haoluo@google.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Nathan Chancellor" <nathan@kernel.org>, "Kees Cook" <kees@kernel.org>,
 "Tejun Heo" <tj@kernel.org>, "Jeff Xu" <jeffxu@chromium.org>,
 <mkoutny@suse.com>, "Jan Hendrik Farr" <kernel@jfarr.cc>, "Christian
 Brauner" <brauner@kernel.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Brian Gerst" <brgerst@gmail.com>, "Masahiro Yamada"
 <masahiroy@kernel.org>, "Willem de Bruijn" <willemb@google.com>, "Jason
 Xing" <kerneljasonxing@gmail.com>, "Paul Chaignon"
 <paul.chaignon@gmail.com>, "Lance Yang" <lance.yang@linux.dev>, "Jiayuan
 Chen" <jiayuan.chen@linux.dev>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Barry Song"
 <baohua@kernel.org>, "Geliang Tang" <geliang@kernel.org>,
 <linux-kernel@vger.kernel.org>, <bpf@vger.kernel.org>,
 <cgroups@vger.kernel.org>, <linux-mm@kvack.org>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <cover.1797488932.git.zhuhui@kylinos.cn>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: r7a7gio1ppro6wdx4xu6xoq18jt74g6b
X-Rspamd-Queue-Id: 0B4FE40009
X-HE-Tag: 1797662489-117226
X-HE-Meta: U2FsdGVkX1969F0dFRtQeH7Qbf1NZHhxoCUNVWV3Hb0o8NzcCvN0dB5GGo2P4Ogi5z+S19cmGiCn0LNvXlZHsW7+5bGSzaRyUlwRIEGkvblHHlZgdj/r43Uup0OV3pzw8hb1uxK9U0lpZK9Aln+Cwv8KjO7VGTGoB8mFD5NwLjTPUgDz96Gd2+MC30tlebjlPocRlecM1FXauXv4VzIz49XqhUTvoQ9VtvE7jMJkVxUlMsnSBTGLNlS5W0GqzTguhiG7nw3ydPRaB2Z7wX+9wG+acOYDrA3uAxxYFQtX0IeYqKJ042PURkQOX/gd7XR2nAvL47RL8X69sjqLVome4Nt/WZQpZXRWXN7d2dDsDeGLh8U0H+gOCxRrp3b7EpautHd1Kz6oMtD1q9mG8+hN9nc0w0Qw2xhop7l85JPZIXQ32xpEmSoNAO9LHTXEuZexm63X0tX2O6YXMm/4deh+pxIlrYO45k6EAXJqyp619bCSRrFJhMlmPkALz8Elea5SPSm/3L6xR5GfmF69hUUxtnvqa0YKf/IefFz8Wm0xu/EQVn0ULLJ7lyUNxeComDCJehtARNG/LF1JaIwp0K4fVvphVoQZmqWqbTN6KLzQb9sCtoHjic70CZ3B2tnLZP4FqFFn1rYXCnlTy7NXPRdkzA/zDtMhKXyrRMSZmJIvR8UIZFnwrm2rzI6gaXoVyPqCI1Z6kzmiSVfVAriO2ez8Vl9gstV3zbQttur/d7mb7OF2Mh9E+fvs7Bv7KYdv4YtBdSLkCVUbFlMITGcRWws2NU7rIb3f6hQkBer9BDg4ieOMKz9fCqjYp1kElMKXh6DwWTFmIfQreIVZ4ZRJY2lrhnFRff/zcoLp7mL3PYcL8wq6xKr6SLusR8UgvVBrXAFr6Tf8iR05L25tmGVU9UXuT3FQ6KHJFJKWeqqI7pOyWLOXa4LG9qXmRwHEU6ndR/I02qtVADbtRME5IdQKtYh
 JQqX1ZRC
 3g+RvIpaqhodifuCefr9YPsq9hO8d8Vzy+1hkN1+f4nuAOPDNVVN3eva4tbJtWNuaaCfHrk+gfmM7mPXE7K7tomaoHU/1RqfPfnLR+R9rWyCXA2qGLfMxN1MM5RRLWVw39Ywa7QVFW6Ttb3sS/8xGzenhG+KjU0TSTfg8oHlQkbbzHlRdTWlJkY9qrG5hVNX9r6Yo57PyL0TELCUPgPkUM1lJ7is1/wgeumxnAZ0PrLR2EEthV/2EszF+4rIOci6sPzbbCWyVJ7ouTYBQZhKSoZFHpxEtSmkJQk/BPcgTiiHmgGHpuB0926veuem3stM81QnPpz/o4dXktZPomerZEImexxQ8ATcl4TLLD91Ivp6PxmX0Jjg3R2VEHLoOeVnpSxe9i2AVsvLhgAKOuehhh3fXbrvsCetraqaV1Us1UYvZ8pSnaMhdjny/XnEDSlMXsjPCAqKgNMdQ0/2G49FFW+lTC4JURrPIC9HpfppethcOfSB4SMzOi82oS2lROZVHdmsZnK6LD0ripXzyga0B2bnmy4VQmsWCE6LIj9lt0SfO5CMStRTew9hE3xr/yBYCg6BYsVJ5WFDE5hD3cLlHIaevL0D4G7hsK8oMGF/BJm+j+RAFqfCU5VNEjSoyOmLeTXoxI9ffm99pXuxgvAdrKSWo8927U/xS7tHvUB28IEz+pagz4nlQGXXR3NAQlALs9el+JLS1u8UsHkPnwKCKpireRsM6ZFd1811zylcq59uBq/bJuynE4QTVwyMOR/GAraZXteNA77Os0r4u5+5yIao58pWv3FmXR40JhhpY92Skf1Zc7upXNdi6YBLjiak5AAnIOWMk0Y1JiKvUD+AEmSOHkcyEkZ7YpXXP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:55 PM Hui Zhu <hui.zhu@linux.dev> wrote:
> arm that claims something userspace cannot do.  The workload places a
> victim A (32M file re-read on a 500ms pace, hooks attached), a filler B
> (112M of file cache rewritten continuously) and a one-shot 64M anon burst
> C under T (memory.max=160M, memory.low=64M, swap off); the metric is A's
> pgsteal over a 30s window.  On QEMU 8 GiB, no swap, psi=1, kernel

No. This workload doesn't need bpf or an agent. One write is enough:

  echo max > T/A/memory.low

Then reclaim skips A as long as B has pages to reclaim:

  shrink_node_memcgs(T)
    mem_cgroup_calculate_protection(T, A)   elow = max
    mem_cgroup_below_low(T, A)              elow >= usage, skip A

The prog gets the same skip, but only after A loses pages.
That wait can help only B and C. The cover shows no gain for them.

Tejun asked for a realistic case that user space can't handle:
https://lore.kernel.org/all/5572f45165fa3ec7d16e1d17eb2c3fb6@kernel.org/
Pls don't respin without a workload where the prog beats a static
memory.low.

> Patches 1-3 are Shakeel Butt's base [3], included so the series stands
> alone.  Patch 4 adds a prog_tests harness for the lock-holder sample.

Shakeel's newer RFC removes the call that high_policy() defers:
https://lore.kernel.org/all/20261122024737.2741569-7-shakeel.butt@linux.dev/
Then patch 2 has nothing to hook.

pw-bot: cr

