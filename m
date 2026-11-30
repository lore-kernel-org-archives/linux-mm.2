Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05AE2606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ja3e+EWN
Received: by kanga.kvack.org (Postfix)
	id F1F2A6B05B6; Mon, 30 Nov 2026 14:11:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF6346B05B9; Mon, 30 Nov 2026 14:11:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE58C6B05BA; Mon, 30 Nov 2026 14:11:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3C1AF6B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:11:35 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D60FAA88DC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:11:33 +0000 (UTC)
X-FDA: 85492729266.29.7D99620
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf14.hostedemail.com (Postfix) with ESMTP id E12AC10000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:11:31 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ja3e+EWN;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf14.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796065892;
	b=DM04eAqXhuWzmI0f3yJuBH76+PWH/8C6IDi4blU777draLZbY5yAANSOd53BvbyW6xN5Jf
	gjdZE1zd5OcLBhjfVOTqQpUh/qDz9r6CIrB2g5kxZKL1lfmSTcKuZusjLy7Rn0zpgayARu
	p7Q0vhzaItsPBOKp5tdLc5Oecw5ZsyI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796065892;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RVwf4+aWSaz6MoVk4X7FW0Zwmq8EHAs7hRYGCg4wKI4=;
	b=NIOQNqS4FCCyXeT5vTcxJFsgdWdpxC/pNoZOK4qlWfQBCURYArmhzxVB9OUvOJszGm5uqJ
	6MkAXADa/TMCSlLQFDrcSit9Yv32W+dQiX94/tex6v1NhFs57lDgELy6UZc9x4iL/9G8QQ
	rGDtwiftzWqM9W2Gfu8tWPyFAh6y3E4=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ja3e+EWN;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf14.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7403766f8f.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:11:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065890; cv=none;
        d=google.com; s=arc-20260327;
        b=a6ZEiJgFSg2NCuXIMjEgtVp2uG8hipSj1Bd6M+Kq1ENPEkCb6AghE0xDAjsX0ToIZV
         MET1BUFHB39TcJo2UtzJtNPkAq0878ifK7cFiyPh0Yy7VmIt9bbYJR48GJsRTHK4u9wh
         uPxJft5uLJWzmYfbOy69SYRMKZblQ3w9u9Loka4ZwBRZniyGKO53gEEZdbWT5ujRjuPd
         OefHO/cAz88yuh0JvnONl52gqfOgSnL8STgwqqXG+1j5/A6Tlch3oZo06LAiYf5JzWQP
         kS8ne6w3DEv4wgnSak053ncjuN1N9PaLxyEAU3WdSSzx9dFiu2AisMBSivb7vwyz95jU
         HMoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RVwf4+aWSaz6MoVk4X7FW0Zwmq8EHAs7hRYGCg4wKI4=;
        fh=iOYSN7TtT/Mejo0aBzgEZgBr9xjCCygUZqrOnL+CWjE=;
        b=pJx2W0qYJcsLi9mEWAkZSeJqJHIOnqlouhL55yjYMRHX28IPuMxKowCSNQgisK0eje
         G9DNQhct7LrstxiOGA6j0oFlYIYM8h+F5Rf9/6lzuHqpcGqkhJf5K2/QnsOuwmc4bniR
         9FfPqJmmLnDREN0W3WSM+D9+QRerELebK9IcY8ZPs1x8SoFILOStKR2Rg9vs0DXLzLiw
         W0fMWn78pya45ilPvU5QZarsDrX5fZDT8lLd8hJlW0do6jzEqdNpjQeCPNrlRIJeEtdf
         KiXrUZ5gc+0xYHG0998YhJDRaTacN/ijp5qX8uUelTe1YILiA0aI2PjTYI5Y6yJe9nZp
         p8Qg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796065890; x=1796670690; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RVwf4+aWSaz6MoVk4X7FW0Zwmq8EHAs7hRYGCg4wKI4=;
        b=ja3e+EWNMMDDVcNWd3/3MYHQ+/0BTHQcmnwd195+sICW017TwwlE+ad6WAkUTJt/uZ
         tZeh89xSnrKU13k0uwynJEXa2bk3Vsk/+bRZiPa7Z52CKiVJJk8+9ek8xQBHtadkBHjG
         P9PKqbbfn7OQ977DHLs7rjJ+pytozmVHOAMnocYCcrrcDMFwjvL8qZ0ZCOZ2ueGTUcHF
         YgfoQEto5CD3cIOjRNlAkEXwTVb2/mb51FiTvgDLskKoZMSL0sxhokcJyIZlaa4BfaVF
         2IllcmRAAdBxTQ+QRYoHxI4KFyndiqCKyrhdVUT1hPA2/17rzF7ynuWSbMMl88+70rHq
         uV5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065890; x=1796670690;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVwf4+aWSaz6MoVk4X7FW0Zwmq8EHAs7hRYGCg4wKI4=;
        b=QwRyi5fMmF00jGM7V4dN9WkI+Cx0dP7UuCUfjF/mhS+jqrH9CbgTStdYzp///t/0JC
         FlUAT+bIJ2RJx4xidn5MvT1Qe+il9kaGrBy1zbBrISLncns6iL0/0WktPLYlALEizi9D
         LtbrkMpP5Zm9YZNJRjNVjb8Kc4i3x9k6SmkbmSj/ev4h3cblHgF1H6VDFL1AX77Zf/6m
         ShHMgP7k+FHawUm1kFiBLtlCh+XvfCndfDTWp04JjcMJQmhmrWuoa3rQ66VxhyLDI5lS
         /DcqQSx4/fUgmGRX9LIrJ9aW4QMADJsV7WSjQ4rl0Wc1UlcgBCcR67CkHVL/ZCcM32Ud
         phvQ==
X-Forwarded-Encrypted: i=1; AL+hErG68d8NXHsE5IaaYGf0b5xUULvk24j7+YSwLCA2yVm8vcHq4uVx31AolXCZFlYLrhfersH8UJkZNA==@kvack.org
X-Gm-Message-State: APuU4Z9qqkTAoaSEYXgcOmfL/uwChh6i077aPsrKLfTLbG+Sp/MZZlxP
	0+b96Y3Ma+q4uD4YXbm+xGIGA18gXTki2piXejabvU6VvtS7Upou7YQcjm/0CSTHHOtz+QbRe+u
	iW2Pl7ic6pGIrFgZvVc0BpyQpl5oOzQc=
X-Gm-Gg: AZFdTZe+w2LPLnePIRdQBuM62UaLM/hNFupwp35qiKyjXw0/GPuZegskFObZ3xaVL2s
	aw/PA1IYMyHk34gyPUP/TE2qzZ+EeO5GuY4kKFbL640yVbxj3ljQItWmz2Y8gDaXMRpgI99HrFV
	gdyQhDG97kbTjHIbbFUw+btidGLIaIeCI8k6DE+KY54P4PYb2L3QZBNhZx3j68pzT2nTdBb8v9J
	BWJX0+ev3O6F/B0DViCvJJhoWXME055LMfYxv8C5g0W34vx00x3dKCgthqiLSSxDDryDFFN1NSa
	4gXCVlQw0FxE294ZZKNQEma8K9F0tw4xbPQ9SVrT1GEzRqTbTzPz5h85F5pDZz5lwaGq6R9yQAj
	/PfO56k62Q6t/CmqJos/WKb07aOq8l3dJnPf5gdLNJIu+AmWO/ip5xGal+kJF+sw+WufKgUV59B
	E0SAM8hoPUQUG3933SMK4OkwDrvV46yQdiGV+8+iC7KUTAbSUJO2TV
X-Received: by 2002:a05:6000:2685:b0:4bc:9b4e:62c7 with SMTP id
 ffacd0b85a97d-4bc9b4e64ccmr27019685f8f.45.1796065890114; Mon, 30 Nov 2026
 11:11:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127142357.1112193-1-alex@ghiti.fr>
In-Reply-To: <20261127142357.1112193-1-alex@ghiti.fr>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 30 Nov 2026 12:11:18 -0700
X-Gm-Features: Aa3M54owpMxkDuTPY9B9LEg4-aM65egNKlKYPX6ZZYTg5coGJLiPCEH_w697e2w
Message-ID: <CAKEwX=NG4CVrqcab8qs7_rOeX-QG2HsOtByG9KfoD-ZCw42g4Q@mail.gmail.com>
Subject: Re: [PATCH v2] mm: free the swap slot of a dirty swapin folio
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Barry Song <baohua@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Kairui Song <kasong@tencent.com>, Chris Li <chrisl@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Baoquan He <baoquan.he@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 65ftums4ttmcd95g3fcsrrc5iifgpbsq
X-Rspamd-Queue-Id: E12AC10000C
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796065891-76098
X-HE-Meta: U2FsdGVkX1+frXnJnRdV1dO3HktYsMCGhto76SgYSpiIF/bCmP9zlG6RrqdgP7jMnVvzi+kha6dsOfaaFkTfGOml3KoxK908DMkGVlF8vNbkXlOMy5bKVX7U55vqhjWQtqD0y7wNYQ1r8RlYVhBs2KlfjHSb1YTFWJzqkX+I6lmvBsbAYdJu6RJ8QTHuvwlOCusPbCDXcwD9rEoJ2B9NkasvjBkoGfNA3WAeCwYCFZX2mPa6kvKUUBQDstpegnOr+UlcgbG+H8Z7/DoOdiGGFB4xyWBBDBzzZXYoXvwHI+YXzYzWKGpZ2EwhavZNfwBcUxv9sTpuO7wro4iy9FKz3FNO9WJoXHrHm+NIvwBwflsStTuN/RMG2vVGxrMivWuaI/kZ1uIFCmLPehsQ1wq+RI6du5E9lqiSf3PRyEL5BGtHRDg/HOg1npDiiksEwkAiTg84eweJ0fbk72L9cyfaFnQM2lmzhzXgwJBA847AshQhgptZrvNYzrSFx4KkCHpaCtewhyoXBhIwmU/QDTgJDlCuInN+Xs11LbbxG+YEdC/tsGj1oosfkVltdG3zQR+KBbKnOqTK4PKdjwMbhNZm/NeaYVj3/JC5wdOvrCXaVP/aSJ1a7lT/5Xpo/JVRRwy70TQsRBmhxrnwweURLdSuLrfLAzEqjbZTb9GhfU0JFMHDkMyBjS+eIPl/966IFGkAbG/93Z2LsdNwQLAt+cE8DbcMGnXE5jOEQcZd2OxJwfEZuNf3f5QtNHqNJRF0p2nc11G8rIC1AjNVwlOtSURr6giN9zf1QiwwO6AHeD+4mUu+RCLXL6lgrqDjKY4nQQcK+iH82MFi0xt2Ri8HD0U9xgVzndE1Xq29QVHpwGIyX4RnQcTrx9nndWqmV27W8lUULS5a3qUzeG/LOsvEaAgcnCkqU0HGV1r7SmydwnvZ0I9MZHHZCML6Qa0pLHOYI1nUGjTImqPwUkaE9qfNVSN
 Vf/Fs7n4
 uhqOjVJzJXrcqnySQHXP6mKOdSCi9NOLNhFR4OfBH6VZDQVSwm9UJ6u0Ugnrx7TjT0TJ5O4al/d80et5Y5wRMmKsgn3ceAT6yLRwYjjqtxiL9KVrQ48u+pjDPxvj0aFG/jsE6gM5AI1zVwtDLdugtg6IDO68qEUIr4ePsuMCWWT2G9FcawQpeMH484ZHVmbi80m4jb/J66PVsQaTNTEWCY+zMpn6+HBjrCQxRtTU0LLtY/azjtKq0R/6je0VcbAHU9Nc983z8ZPsBxomlEiwRtd0LyZbyd1t5Q4cfyxSkpONltjV7w0h5kR0grQzIeKRAzM5d3SwJ0oZ2/UPTVXQeIbxOITCnI9XLzUf340Rz9v2zQK99hQPqXb0rV4zWbLgQQyp0EwSngIb2L6IfzXditDdGYZlR+pTG2VmUW7j8uIDtF1eaq7ozImAfu1YTGirY8qH9pjC5aHfScJ47d7BgY86DdUCqXItRAoIybp1MgBrwerodRBDE05B1zXFiG5/siNemvHHoJdNmtTHDSauVGPKoWBSG/6QPgJhBCCQhdsEuWUu3t+FCgS6UqFPMAtsSC2CeO8Ra/OzK7qV9WgKJXu6kOEyiZPMJn6vqKJ6fNzusCgWDHFug1asm6G/qtvSHXzScd2zu947GHWA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 7:24=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wro=
te:
>
> do_swap_page() frees the swap cache of an exclusive folio on a write
> fault only. But when the folio is already dirty, the copy in its swap
> slot is stale: the slot only reserves swap space until the folio is
> reclaimed again or its owner exits, and the folio has to be written out
> again anyway.
>
> The common case is zswap: zswap_load() drops its compressed copy and
> dirties the folio, so every zswap read fault leaves such a folio behind.
> Without zswap, it only happens when reclaim bailed out after adding the
> folio to the swap cache but before writing it out, or when the swap
> write failed.
>
> Such folios add up, and they are expensive to free at exit: on a large
> production workload, the exit time doubled when zswap was enabled. A
> third of the increase comes from the folios left in the swap cache,
> each costing about 3x a resident page to tear down; the rest comes from
> freeing the zswap entries.
>
> So free the swap cache of a dirty folio as well: folio_free_swap() only
> releases the slot once no other page table references it. The only cost
> is a new slot allocation on the folio's next reclaim, which write faults
> already pay.
>
> On the production workload, this patch removed that third: the exit time
> decreased by about 15%. On a simple microbenchmark, 4 GiB of anonymous
> memory in a memcg pushed to swap, read back, then SIGKILLed in a QEMU
> guest (mean +- stddev of 9 runs):
>
>                      base            patched
>   exit time    989 +- 24 ms       502 +- 28 ms   (-49%)
>
> The cost is paid by folios that keep cycling between zswap and memory:
> each reclaim allocates a new slot and adds the folio to the swap cache
> again. On a kernel build in a 600 MiB memcg (-j4, defconfig), this is
> not measurable (mean +- stddev of 5 runs on bare metal):
>
>                        base            patched
>   time (s)        592.4 +- 1.1      592.4 +- 0.9    (+0.0%)
>   sys (s)         256.6 +- 1.5      257.5 +- 1.4    (+0.3%)
>
> In the worst case, random reads over 4 GiB of anonymous memory in a
> 3 GiB memcg, so that about half the reads are zswap read faults and the
> task spends all its time in the kernel, throughput drops by 1.1-1.4%
> (mean +- stddev of 5 runs on bare metal):
>
>                        base            patched
>   reads/s, 1 thread   37310 +- 182     36889 +- 77     (-1.1%)
>   reads/s, 8 threads 291937 +- 802    287954 +- 373    (-1.4%)
>
> Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>

LGTM FWIW.

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

