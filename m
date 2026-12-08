Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D598606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Y8VFPX4g
Received: by kanga.kvack.org (Postfix)
	id AE2F26B00EF; Tue,  8 Dec 2026 14:21:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A94786B05B0; Tue,  8 Dec 2026 14:21:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 982746B05B1; Tue,  8 Dec 2026 14:21:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 639EE6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:21:02 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CE4011401B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:21:01 +0000 (UTC)
X-FDA: 85521783522.18.530A681
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	by imf04.hostedemail.com (Postfix) with ESMTP id AAF6E40004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:20:59 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=Y8VFPX4g;
	spf=pass (imf04.hostedemail.com: domain of dianders@chromium.org designates 209.85.218.43 as permitted sender) smtp.mailfrom=dianders@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796757659;
	b=1abfQ5e/MAOUfeXCTxKTTDaXKvdFtR3d61+gQ7XrYsKjpjlu6RN7tl3xl5OWi8y/h0gZT6
	GUgiUQ9BzBmeQH0LFps8Hg31BKrwVYAKHKvY8P5Px32j22DQuZLtGtmTgSN9lx7K64nBxV
	ND7paTjSc7QsvEc2vRcI757duppS02I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796757659;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
	b=Pe2hSdw2HGCNYZ8v5WUWkzXBG2L3xtUtEGBeHPB8TVxlChM/PhUygIxVb7g/TbOhPLqeoa
	7Z+/NVB3PuDIeccMLaTRtZH6LvyczU3sUMnX7nYMu+6nA7LxaAKV3CbAmwHjInYl1L+2Qt
	THC5Wtod7mfB21pvuYsH358rtMZuPIs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=Y8VFPX4g;
	spf=pass (imf04.hostedemail.com: domain of dianders@chromium.org designates 209.85.218.43 as permitted sender) smtp.mailfrom=dianders@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a192844so9479866b.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 11:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796757658; x=1797362458; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
        b=Y8VFPX4gpHpP5oAkmpc+XbO2ta6LnUvH8+XeoKP30ThZ+QZuGJJGiFDlosKYofkLFM
         nruC9+9RXTyyilFZ63W4n6yMrs+9LZ33dGF7LgXZR/YXh0gIB5ZzFGsbp8ijE7yihHUA
         6NtBgk91tttH1DOHPsjcFv/TJo/AC6Hv4McVI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757658; x=1797362458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rANsrkLggElzLhLgJSgtQgO1pgcPrugvqRWce5WOu4s=;
        b=rRPGWRu5VdBjVnDu0i6K5rxOi+uqXCZNYcaegY1/ukLpgMrX4chXXYEXMviX2ebxLf
         IJ0NWEJEWt1pcOHdXcFH/UaxnxsZzoVc/hLMpgexEQ1Xa1OJUt40Gihu7pi8SsgKx24D
         86Zs9gbwq9yHun0Q8YpaA2XWtsV2bcOEP26IIrGst9BgQrR0Ppf/3UWPTPlOTBqXRk01
         tRtlaw13JXt9G9QiuGtOdhnt2w7X1hWfxgBw6DOHGTtD3AtnaXELbXZk6qOkfRhVqgvY
         PCawllmJQNkLFmPE1HFOYGgmn2nUHIWr/KV3nXHn4pZUM/eautQyL387Qal3C/ZICjJW
         DqgQ==
X-Forwarded-Encrypted: i=1; AL+hErG8Okktpmpv+P++BRqmk4JLOA6VPyqN9Ui8FAwGBvyXAIns3RtULnxxX1Drw+8IArxqU2SDNvUk0A==@kvack.org
X-Gm-Message-State: APuU4Z8tVsteJvQ6MWaki7PNUPAbCDnADZXPMwMgK212ZGpzfH1+UOUY
	lRYQXdU4sUgZTWxx652KZ2Ss3kDRvHBnx0exkea9avK87tI/b5PRbiWRNMnWjP7uBVmXV3wvaiX
	NZZohwKkP
X-Gm-Gg: AZFdTZf+r58DVZCiLUxQChJsR0m8lmmvXo8xOIXdxyNNipWywqlH0doXv+FszB09NAx
	NvAqGk0kP8Of+FSDY3/ao7Nm+/7biwUJQqgPDe9x9J3SbkpWF1CUMHDpkY7Kq2yafsb7XNg+gja
	4/ZixNZU6W+g/zF7E/T1bZ0/aPXFcqAyHWstV502SULBWc0mrtWlD0uKaZFo7jn0p2lOxIrAFmH
	ZZ3buNOuRPKDMT7inxsFcd9hLE3d3xFHnihnciClIgyKEZnp1QzhkJxWFqD/8KOYqiIGcLEiENy
	GiS1XpIUR0i3lFxwZtwQvPX16s+De+EMPo2OElzQ+MXV3eFqSGXS37wqoF8HH1/9DHB9vuu2swL
	lDhVY3QSq2PahJxHitgeh4kRnld0x4LnXorJz6peKeo5zifsWC5cxhR6kd07QdGjJlvT/OFh/i+
	DzTSFcPCuOF2xTn+L/lDKT/SxSGQtju2Wb/2y3sxHctchtracX+O7tUP9SR3HtLzRoXY0koFFpz
	U1+8rAWTihqnYHV8LFjNmcotniinzlty+QkHzNFPmidkEN77qeRvFbfkQ+94j2UUQkxSfrGyVXs
	llYJctM9Uq5ilIrLHSK16YKr4pdYwRwzCC6tSAXMFwHmFV6N93MaO5nMQxG0P48RmD0=
X-Received: by 2002:a17:907:1a84:b0:c55:8c17:3797 with SMTP id a640c23a62f3a-c5595e46304mr47666766b.5.1796757657889;
        Tue, 08 Dec 2026 11:20:57 -0800 (PST)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com. [209.85.208.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm5225866b.34.2026.12.08.11.20.57
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:20:57 -0800 (PST)
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so161702a12.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 11:20:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFFH8f/WAtUC8/jdCyrVMB87o3n4o0VKhekaJ8Rn9fwQbhGBXl+pnwtbK+Jc4D9MP2jziLBqYhaMg==@kvack.org
X-Received: by 2002:a05:600c:8b86:b0:4bb:6f45:2a6d with SMTP id
 5b1f17b1804b1-4bc0ed21f62mr6881605e9.12.1796757327878; Tue, 08 Dec 2026
 11:15:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207195925.14861-1-mason@kernel.org> <20261207195925.14861-6-mason@kernel.org>
In-Reply-To: <20261207195925.14861-6-mason@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 11:15:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WBc-moJsiVAm+gZc1x=7h6mOFXzubUQWyN0bPPdy0ikg@mail.gmail.com>
X-Gm-Features: Aa3M54pe8reOvyrWVCpy3lxst42xmKwka_8ls6trvcPe36vqO0RwKhoKwj1cTow
Message-ID: <CAD=FV=WBc-moJsiVAm+gZc1x=7h6mOFXzubUQWyN0bPPdy0ikg@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] kdb: don't read the parent of a reaped task
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, 
	akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, 
	kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, 
	memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, 
	song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, 
	kgdb-bugreport@lists.sourceforge.net, sched-ext@lists.linux.dev, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: yfhjk7t9w86en53m7f13558kikj64irt
X-Rspam-User:
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AAF6E40004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796757659-130778
X-HE-Meta: U2FsdGVkX1+B/pkD+vpiotRi8XK53/9Sw38sHBDP3BZQ2FjgTKTAlsOmJY9OCTF+zNep9p+q9JZtDQuZzwX0HPsXcBp9ouScB+nHZl4OK1OPU0wkcfprFPn7Du4HrLvTYg3PIa5hlg/CjWS+HWSWTPff/xMX2pz7w3r9x+7YV25Rqo2jxImSfgLy3IIBtrsQLZwXh+ETb49x+YlR/eTmY1LdedeWNgAS9IXE/7Yy4d+xwGOzcLBd3BDuu+x988ckGO2snxXM8o9HVrztUbbrE5/Lj/zltNHR9THK1kL/97xKs7XO83+gI1et+zqhCwxuvNyW9kshmW2Zk7NVYQrS90qHNDfGnj3hPNMyq9ksY9UO6W46xJpztl2G7Vc8tfticy38dg/btRwK64uNngdo7UpKI08GxkJ0/0X/v66VeudYrFIKB4Igb2XDTOSkWfoGmWRbSaqRFSZq01O5xpY3IXMcU62qZESKbjFMfirnnoRypwlbzjKpCJ1KEmX8SkfMDj67nKzpgsxFooDmBsQJXc8a7dMhj/K5EzlMQ9dEEAqFvRecSM5Cnmw14Ect971MQQBF3ZGsuF1cTep/WitklpOhIsjEtmhFeq6bO+p3jjC0AeNTRvufK+Z6qeKBiHFiLL5fj61rqPbEDSBUfZ4HP/cV5mJbl1OLKpqWTiO5TKP9eCzgYL39WJmrW2twKYU53+vjL5qwjvcCRgCUANKvsNqVk4V4HFhblNqpf4Rt3HlG1gJGUcmjEoFTDOnKwKDK2PIx78nNgRBkSMie9JABvfcUp9M8O3OAht7oFybwOrIfLtDIwhzGhltAiRteLnK/N53ObjLizllJUY6SRtjU422KO3QuqCzEtfdc8/6DnSbxw2SP4icx8WWj1h44aPxiWr5XrxUWO0mZy5ZeFcw4ukP3QRMZ0mSMZgdjIycswEFnkD4E78Vd8uFh6j/UkCQsnEoj2W1X40hoFS90937
 WcE81Yp2
 WcpRBe4NKe4DEkALtFWnkcXHFGHEpEruGJlFKmMmlSHpMCB5lbHWrVWcNaaf3CAPtkIjrVX9HVDfTQVDV+1uwNshSvvYVy/wZTPVQcjm7kHIPH0oNe0jX30R5sZKdn7/PF/W3uKDea1PzIiY1PIFgCZNKbcj/1XhfrCyTvVPrU+69kau1x/uDiQP8gXzaIdC4q4XIhCZCCpDKHb559R8Eg/CR1jocsE/UMp9xk6trFS1GzUHECF+j1uc+m3tNkeA88SLA3SkC/uS58fRVyJiUBW/D8Cs3PgjTbqkZcuv+ZSwcYMvsRaAf//XREBKJgikCp2Lv7OD8+aH+IpIieGCCnOIVm8I3/qneZS5M07MNhKguNGdN8BJlKhEHHQv+khLTxxBq2XSVFwcsMc/MKXpBigP1mHc13Btm8AvkthpD+fmJYUUbTzu9K246GwtDL7sgRWS14iSytkE8NxMx/kYGfoCybQ3hAAXo17pTI6tePsaUo/zo2/sQ9PFfMaxYHi/HcL/Z/w4uN5ClZ32VtHBf7erN/LRURbEueAvw16gRJdZrVAY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, Dec 7, 2026 at 1:47=E2=80=AFPM Chris Mason <mason@kernel.org> wrote=
:
>
> kdb's ps and bt commands cause a use-after-free if a CPU is still
> running a task that has been reaped.
>
> A task that nobody waits for reaps itself in exit_notify(), and runs on
> for a while. If its parent exits during that time, the task doesn't get
> a new one. kdb_ps1() then reads the PID of a freed parent.
>
> The fix used here is to skip the parent of a task that has been reaped.
>
> Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  kernel/debug/kdb/kdb_main.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

My local AI run pointed out two nits, both of which look valid but non-bloc=
king:

1. **`__rcu` dereference on `p->parent` (`kernel/debug/kdb/kdb_main.c:2200`=
):**
   `task_struct->parent` is `__rcu`-annotated
(`include/linux/sched.h:1100`). Directly reading `p->parent->pid` is a
pre-existing sparse noderef warning, and if another CPU is still
running (either via `nokgdbroundup` / `kgdb_do_roundup =3D=3D 0` or after
a roundup timeout at `kernel/debug/debug_core.c:718-719`), an unmarked
load can race with `forget_original_parent()` or
`__ptrace_link()`/`__ptrace_unlink()`. Since `kgdb_cpu_enter()`
already holds `rcu_read_lock()` across the session
(`kernel/debug/debug_core.c:592`), using
`rcu_dereference(p->parent)->pid` (matching `sched_show_task()` in
`kernel/sched/core.c:8221-8222`) would fix the sparse warning and
ensure `READ_ONCE()` + address dependency ordering. Not strictly
blocking since the plain dereference is pre-existing and CPUs are
normally halted in kdb.

2. **Header include (very minor):** `kdb_main.c` gets `pid_alive()`
transitively via `<linux/ptrace.h>` -> `<linux/sched/signal.h>` ->
`<linux/pid.h>` (same as its existing `find_task_by_pid_ns()` call),
so it compiles unconditionally across configs; explicitly including
`<linux/pid.h>` is optional hygiene.

