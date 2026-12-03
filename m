Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B936F606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QT5EAVOX
Received: by kanga.kvack.org (Postfix)
	id CA6636B05B2; Thu,  3 Dec 2026 13:35:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C7D996B05BA; Thu,  3 Dec 2026 13:35:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B93746B05BB; Thu,  3 Dec 2026 13:35:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 44B006B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:35:44 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CC64CA84EC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:35:43 +0000 (UTC)
X-FDA: 85503525366.16.DD927E9
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf09.hostedemail.com (Postfix) with ESMTP id B9C2E140003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:35:41 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QT5EAVOX;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf09.hostedemail.com: domain of bgardon@google.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=bgardon@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796322941;
	b=S3GG8aZ/hR/TKFM/8V2ZZ84Ut7a+AS0/uZUTUhYuDyIP5psEAqwci84GsvG7p2RqPDJYvc
	RX0g7QeQsq4gBsNaLuLcpWApcBgjloUJYNjPNXk1lyXzMW6pXyrSm5z6YKVq5wc5oooYn1
	FbfTBch7EoSvLfRtQliggSmY0CjKwa0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796322941;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
	b=hgY+tPot/4t5DkwKLt9ytiHCSgVYQyJaYSyWR4KycoPmghg8yaV3+Zvew4mc/NRPM7jiNV
	HFE41fyBSvmTyAQZlTM2R2CdMAsJA7cIwwRaelzvm7qdSWcOM8YK9ZqJWd6cDy3cgnJLZX
	ypzxG8gCrBqREBXqa4xARakgLA+i0uQ=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QT5EAVOX;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf09.hostedemail.com: domain of bgardon@google.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=bgardon@google.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso951455e9.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 10:35:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322940; cv=none;
        d=google.com; s=arc-20260327;
        b=amVjSp+PvQSfGlblxXg+yaMT+VK44rsEVth92XqXYdgxqfyv6asXGeRuo9uMJNdyBA
         tGhRu57Ey5kLlImgbWnevUp07Gf/4aYG3gJpFUfeb1/gI6YUhRWdU3YwZuNzXBn6vOSy
         p4P2WjbEwzNZkdzoCN/dvYD4/1BPnp3TjFfnrQbQ+YSj96IZ6FroW7+ToFNfpRUIbGdC
         +m60JaCsdkg3VErZXsYz6NZ0FtDOD+m74jOO5AKVOVkIpt5fW5U7R8clUR/TZXcCO30K
         YIgioPThMGdGf1c0XvlFjH4R763zHegqZaWLFqcd3xqlHFSzpQin4NvaYEETTmQKOfiH
         LSIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        fh=9OJx8QA7N1anNkScuIasvynMW4M+nsDKY9+zDE3KHN0=;
        b=JuNRw1/+fiA0eApsjoT0fFRlSnpKZ39QCqZgDcqgeb5L37d8qjo1SQhqOK/Bybgld7
         XEHimmDjbRWedlgRYUDgB+/84Bs71CoaE5xejj+3iKk+md7XCUj4JPHs1b/wBR0+TeHu
         1aEXvQg2n6lUAQNpll4EDk56I/g1rPKg6YZw37G9wg2Z/bdcRKgS3jVJ1nmxP21yIRtA
         EdTS7gGh0R/HHeoHhhJYdtydpuKRHakvWHMWZefMBCldusKfLx5zT0ck5XkXK3SxNtTg
         eTdmAv1v8GT5Wcjlw4knighXnnSEfBrr4MBDNZtPQxw0yU+SKXcD9Q/TFtNzzaWqPjX6
         uGMA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322940; x=1796927740; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        b=QT5EAVOXIzQLpfU+B0An/9N00NZki4JR7LY7Ft8mPfhIwiLOILDgcY7NvPeV789fPZ
         E/TPtqhx+SLoddyPjHfLbEHozv+RkBuQrLfuYlD7P1PF0Z/yuRfwYcWJkFuq02+K4gXo
         +38jHo9MqAnxGT4KI/pjMEdr3HZUf7yM7ibE9oMvm9rFj0DBARmHBdx2MDKi+b/p35xm
         Nz7V49ZlX14H0+g5RZ6+KJlFnjBizcgT28WZfUuUkUOdYtUaMKDY2nYKhRjKH7Eni5rY
         9+RoCvbg2sBng0ko3rGrCAI6WX/vTsPvUjpX35tXv/lvpXZ2ve2pim1q7af5iTU9bqzP
         sOgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322940; x=1796927740;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        b=Ds5v7AHNwPlmsa5l4Ryzs5Qirjgc2F3MnKgAKuLTXyUsJhC0mU+wbgDaLnoTbLHEIa
         G31yfJ7EriO7k4a8Rdj+I82o2zxAS1s7MYZQenLUrClIrukUw2v6OiPgj4XqAUTh6Emn
         1JAQQw51LZGvMRHEpN6pgKIs21FwKdrEwkQbE2t9fQeqOa3EY8y28zoMT42L+2BR9Wvl
         ko5YfuvfzP0ajpFaQjlGt30qmB4cPB8MJWd0fh4u2iuFizrUV6bmky3GGHK/y5JIvBmP
         zj61ghDRZaW8YHusQaZzckvJOvORr5zPuPzrhWT7yq47xrORsNs9b7hDzeGZGXwvH+Ka
         1KQg==
X-Forwarded-Encrypted: i=1; AL+hErG6XpMT0tVKA+qTCk50Y7d/Ges0HCqkHo5+jYq8TMX0s10wzYb1bdAh/sLRTsGpzRtwX1vttaTaJg==@kvack.org
X-Gm-Message-State: APuU4Z+9FxQsc/WY+siPobp+TjM0U4AU0jvUq5MrpkCQETxVaaXNDhrk
	wAC+KNO75JBWuCgAZc9csZV0uDo/Q67IRXNLzp23K1LOy63HV/BQSbCYQlLCSvk5BmzB+AQ3jTW
	z6PBTzwr4jgGu4q5FveVZi+Urx+pVjIwg20vtncd7
X-Gm-Gg: AZFdTZfIlp0iSzmEwV+CFvwth3OsxWqpya/Y5gPFDV7o8vGiD3gXBfU1YtXk85lLiJa
	7HzuuNr76KeL4fnft6u0uOTWqxOt+wKw3EoCNHA8XCF+idNLnGTE4uGdXDXG4VnxpAwTeGCfZ0m
	KZ/xgwcX6TywYbs//yOenDh8DuvZvADa05LTt5BDDoQI9P9gj8a8GSzDntFbiDMyogQpmcncz6G
	Fd146XmI804+okF+sfNnWS8TogZ3t1cImlUd5lmEjuVP135DQrt1jj3HVf2D4vi0phL2c4Z1xqi
	vwGJv+dNAkrOFtdSUzf0MdkRq7SgXbvIbNPTuGWBdpNmCax0rGzrmiGJ7zeL7lpn+inTj6BD8wX
	MnHNr4URz4S4v9ibUzuOaK4F0pfR87J3F+DS0
X-Received: by 2002:a05:600c:3b88:b0:4a1:e672:5721 with SMTP id
 5b1f17b1804b1-4bb8880789dmr1003372725e9.13.1796322939830; Thu, 03 Dec 2026
 10:35:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <20261202210415.517651-13-bgardon@google.com>
 <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
In-Reply-To: <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 3 Dec 2026 10:35:28 -0800
X-Gm-Features: Aa3M54prl7gy-5AUuWa8vZm52pDabTViuJpRd65mQsI_1RLV6_mTlUvk1bJ3aOQ
Message-ID: <CANgfPd_NkJDvbFj-3cjcj1xSoeO8wQuVkcs6GEtxXN9yt171SQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 12/17] mm, bpf: introduce bpf_oom_proactive_kill()
 for proactive OOM prevention
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Michal Hocko <mhocko@suse.com>, Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: B9C2E140003
X-Stat-Signature: jrykx7fjsxd69s7u3j7ysrzcg98ewq3k
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796322941-805632
X-HE-Meta: U2FsdGVkX19Qten/FvMcx8Q7LNlVQ+jukTHnfHmSFTpRTK1IerOc6sJ2+eTfVkdC2JN3CwgT0i7928JaeZ7hJvp0TKm9BYy/SNGeEWeo65r8pgQgq5ItKIXkwHVPEQwK+zD+3amvR35hZAlMdoCGXpsZpxnah4Ye8Fkh00mKbOmF+noL71Ozec1ygse2L8ELYVsO4iD8Rakj3g8tjsNHCgcQFMDSerB+T6D1JXgWFTXGjkru3pn8hoSZdS946E3ofrAGYvPWMfjh1GOcfwtWFzV8wTGfW2sUcZeYEsX+UizatUCsHPGeP2xIPt0TZs2X1cZXlnY3/TocJtj3v3bOsA6uYGfZtuV6+bNzB+nUeFZ+Vs4c2qtama37jYAyCVI3jX668xpKv9s1U1uHjDowstRfmz/33vCho/9w6Qj622kTRhtCPMAk+K/OjdSqcyK9PL+gdZSwR0NJ8JaqOkfPPSjwirBiu275qLLFHdAqbMUUp9cg6+dg4IfflAWvfTLBCFJNeGmUqZqcQ3Sjet3fjaj0RkTi8VSYzknuV9LIQL9gPZX/0CJURW4LgC2U8wm6AN3DQ+s8QWz6sRnxiDEeHNYKeQWZPGNOnf0rq8dSQZt0dvf+H7JuSS4Hd1bn7sBmwLWYmCCU2hbWRqbiLJvke0BuhI+4Es7fHxm231tIuVNmKghtUc9gPhpBWJ/e+X6V52Mi9CYntgkd7K3ruaULWIAqbj/mJgGcWBUVH/GLGkKeHuBn1kGTHpRO5qZ2krVe2TfcT7a+It5NGGgaB/XudZD/2hWcKE6AdkX8OGhtYmJyA2p5MioxmZoFgABagKweE/M/h/C6shm7wV0si1uevR+scExtlHNPTFZTApU0ACDlrFhwhiaTMcuRfafsKZAnBZ0+wvrNRWMJyHCGjtAIFi47RnG008DhmTT4hN9RacPhmv5q9Dv7xw940tBkdbOH7tGQ7eVeJ/SMMNu6OYO
 1KSAU0jX
 8W9tPWQPZ4tqacKc+rDsWD1zobfH6myiz8Phu+MjcuqUChm/NCE4B6NoSbqVolRYiNZLEaR3UEoPTn73fUyeY6mhJJFByPH1FLZqDQVeo1EU71wW8r2vLO1axWIxqsxJPYHhpWcrLx1soG53nz4Tdj/daKZ998RX4H9P4+1zfqxkm1J9Gx0Ds8jhA6qqBLrsYgOxRDJ4BBuKXtgVAgEamVwoGl4m3h0zWYaiNbxMUUAYFApExMx9QY4Ox1CyxHSZhdw7Ewhq30zzmRx1nVFrJ3GnR3l3t5hTSj42N/mVlF2JkgrdAQ7CtY/nYiE2koABiuen6Pd6IQHpqVbsfZJevS+EEzlxYHK5Yiy5q94NhWvhwTvA1bSHAXdWbqxm1kSZ7gxuPamxfsQUTVME3OyPQW2KC5LTTKkJtDh4XxehF8Si0fbQDsfzNzugvQNFhBBZZWz4I7/DJ5RwQK1hjT/Ybijcjyebvcsrf1pucOrLyW/KGHDzLon8oy+E32kUhVYqSceqAXuvVWvhQj6F/AU4Dz0Vngy0Q1s1uMzfe4eN5lZc8BLM2RfSWg+j1+D5NNuRbJhO+nKTAEe3CCEFW55xpHqWXB/TrjyrdQlXNCiClEuruqEkdN7HJvbtX8DS7L+M0DVWg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:19=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 02, 2026 at 01:04 PM Ben Gardon <bgardon@google.com> wrote:
> > It cannot directly terminate a specific task chosen by a proactive
> > userspace/BPF policy.
>
> It can with patches 2-4:
>
>   proactive prog            bpf_oom_ops handler
>   store pid in a map
>   bpf_out_of_memory(memcg)
>                             oc->bpf_declared is set
>                             bpf_task_from_pid(pid)
>                             bpf_oom_kill_process(oc, task, msg)
>                             return 1
> Drop this patch ?

Ah, your suggestion is to have a second bpf_oom_ops program, or second
hook point in the same program, which handles OOM selection by pulling
the first PID from a map.
Then the proactive logic populates the map and declares an OOM on the memcg=
.
Certainly that would work. It's a little less direct, but probably
more composable / BPF-y.
Good suggestion! I will drop this patch and include such an OOM
handler that is auto-loadable in the next version.

My main worry with that approach is that other BPF OOM handlers loaded
on the system might be invoked instead and terminate a different
process.
I'm not sure we have an easy mechanism to prevent that / ensure the
intended process is selected.
That would be up to the system administrator to prevent.

