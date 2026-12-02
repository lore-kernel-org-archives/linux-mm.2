Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46244606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxWvr44c
Received: by kanga.kvack.org (Postfix)
	id 663086B05DE; Wed,  2 Dec 2026 01:09:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 613CE6B05FA; Wed,  2 Dec 2026 01:09:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 529BA6B0609; Wed,  2 Dec 2026 01:09:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E4A206B05DE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:09:18 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 03FA81401D9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:09:17 +0000 (UTC)
X-FDA: 85498015596.12.4A0EEBC
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf31.hostedemail.com (Postfix) with ESMTP id 3019220009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:09:16 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hxWvr44c;
	spf=pass (imf31.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796191756;
	b=mdFGXa6zVOsXJ2CPXlJBbTfZRraJCpFZuiCO8J0v/mILrkvZb3V4th9iqGXNnx/nsvLfFx
	tTga9wb8FG9AGw/yk54djCh5guKaCGBMHpvRAOp06DtJwTDTgqDNDvM8Dm7w7D9RjJrn4N
	Oxnzl3UW58zQNYDDAY1z4BxzQTp+xZ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796191756;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
	b=sdSBJQK2J+PmVk9cccMYc7Rn6LxAVrFgpgE8KJeTtl21EDixzGJzzqhxQhO8kA+mGqdu3d
	xIFsVB2N5gbihKAjOxJ1Flz+Vbt/3f44qtHkRc4AX6dYfmxMsveQm6XY1wQpr8xJOx3BTg
	jTdFBYtgIoRVmGtgPDyyoBhGXOlq0p8=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hxWvr44c;
	spf=pass (imf31.hostedemail.com: domain of kmehltretter@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=kmehltretter@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so101099015e9.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 22:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191755; x=1796796555; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
        b=hxWvr44cNhmylmdOqJE1DgyJ5hvBQTz0jGxMx9IB4/plKsLV1oy8QJRIJb6DA2bTSe
         9zB0Y8pP5Zah/4MGZzz/qDYsmgLmy/ey9Mncibv2g9FMhNf1E+GSBmfQ/lqSYKjJCqgw
         TjjaY6QFwMtW++nemmYFzuKnftfLOnzY6nnB7e4pfv6SU0taG5G+O2WfbIS9i+d4J2QC
         KdstwxfYJQRgA9ONKjqbgm8V5nnvR4ZpAZQGCcdWYn2DmRoE9RQiJBX0DSE2XitvPelX
         cvJ/q5piLsqzRIvl0U3qPUhC7Ol1Q8sHiHNjD2DbjcuPWlhp2L2j/TxUUSjxVUMjtNOh
         ppPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191755; x=1796796555;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n7/xgP8oHCXbHz/ksq0hmo3GBrxmer5ps0XmzqfBmhA=;
        b=kaMHfCJHusm9mnRg97/eZ4vdZ9v5QsgUmhGW3RXFJ8PtNGoMWZKUauioDfiIYIupYI
         aEwGIL07v7JyubiLeb3PTNmn5I/a7RT1+B/cSbyP8mC5rJikSd+vmuq1BnOcpZZOUpTP
         3AufKbyZ5xp7EEM9h1Dnmo72A6+uqoycM3clx9voJWc1j8mYPnDz/XgFD22nTbcBEtD/
         Aok1IF4CWHg1tUYrsQJitZUW8jQYhpeVGtr7u4STt8IOCkd6nJXLpI//5dWYP+nwp60Q
         9bCB+Ny1wPv9bwi8TXXI6shXRCvau0io8LUppcBNsFZJl4b/uXTyAY66jKyqZk2I/TpV
         jt2w==
X-Forwarded-Encrypted: i=1; AL+hErEkcdYS8MZWPyHpK7uXNz069c00DiYoceNxhKdqkjp3wreVdxOOTCzdAdpIfTpZ3QryVvA6U76JHA==@kvack.org
X-Gm-Message-State: APuU4Z98yAq4cRgWa1N0xejFesEcUcL5WgWq5m0B7ePV8OYwBo0EHNUg
	rM+/cUN/h6IXZ8Ttr705o/Qx2VYqTKnN8FdqP1UnZZKaJfzP2f46gCHi
X-Gm-Gg: AZFdTZe1SUiin0mrtqI3cnHHogvPjPfP0EANf9BHPZI2/SYLCF/5Fte2e9KiaAYN5Mg
	5muljsSJU67b5pFSbh6RtLuvo1zRR+P/DvXh8LcfIBiW7t6WLK4dZU/qJdwjpkQEAmEVMkOj7Y0
	JYxXSEeZIJoPlxW6cAD4dFy7T8tUUF85viOC+7we23e5bHDuYhN0zS1g9Rjbb089kE87jj4i6AQ
	zPc8I0A1cDkAEZY+NRLgXapqOtFlXUxDNDDaUoC3p5Fx0+ZZZqAKCqF/eGcxpYbzETUl6kx2Rmn
	b2TkXzzDbCsmd2vOW4w4Qs5p8gqPcTv1BAW10jYwP3uMhsdNahexn0MFyLrsqeZiKSkPnty53Wl
	FnYa1T1SN5GYjaH0tBZvfyggNyACkLAp7YtzUJevFH3q0Rhufj0Tf8xkrvfSZEreLoBOFDTFt7V
	BwlnFxDN6+Eay2oJA+tMKxUBvmDyWk6a3pkev4vFu+j+3OZy4ao6FdQnZe1qV18ZFKeV1IQr2YG
	faJZbeexTzseNd1XV8zrv0Hcf/aqOKz5255qsl/gc6bjT894yGHhRrFOoyakOjxUCHcxEB98Z3Y
	SSwKJmTWtuce7RvWXXFS9e9+GlDiqm1wi5o+e2ob/eB/pmH18ENroe9Cph/tYD41LREydu2g2jh
	95IM3VU7KC6ez4M6GomECbSYhUDX6Xd6zg9vYPcUOkimeAClV0j3yiRqvswimYjA3/llYskvHKl
	2LQBdarE4Vg7Su2mKdYOdNvLFS2pbZrihghA==
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr744973085e9.16.1796191754463;
        Tue, 01 Dec 2026 22:09:14 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-b32d-7d01-e9ad-246b-fa87-5267.310.pool.telefonica.de. [2a02:3100:b32d:7d01:e9ad:246b:fa87:5267])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm738319875e9.0.2026.12.01.22.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:13 -0800 (PST)
Date: Wed, 2 Dec 2026 07:09:11 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@linutronix.de>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Amery Hung <ameryhung@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Swaraj Gaikwad <swarajgaikwad1925@gmail.com>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, bpf@vger.kernel.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v3 0/2] bpf, mm: Avoid allocator deadlocks on
 PREEMPT_RT
Message-ID: <aw-1ou1al3d9BiSG@gmail.com>
References: <20261202023506.35176-1-kmehltretter@gmail.com>
 <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DN9YC72FH4X6.2K5BIJGDYC6HB@gmail.com>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 3019220009
X-Rspam-User:
X-Stat-Signature: oepi7zcwmr83f5m8pkqn6npic4xqm9eg
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796191756-734255
X-HE-Meta: U2FsdGVkX187I0wG6sm/DkHjjAFaZFkhhxIZg1Ysgvq8WDuCJH9lkaUZlw2+BI/T4+8jAfnNWiQuHOdPAlHOI92pxqwc22WUWXM6G2LOn0EWUwnor6YqsSjVfMgXUbDRvHH3HgkvwJCC3dSyOWMLfdYRwdMQW+dy15ug7YtX3kg9nMsYijAemt+jTn8/O8/BbmfTWzT1zf/xXCxQEj+rTQFxKr0mNLFf1J3w9D/xKGHyMwo/hdRQMhRN4jN2csPUVCp9jwQfU9cnMli7/zI82z7Vb78L7RooOqRyd4wx72i5m2eH3RblHc4Xv8oGQLKJFTfetuGMi0+9k6GpRIFk0WQ/WWdMI7yeJ+AfqRABjpVqZsrjQKr392XScaeTtlcbWK/qSWOZosWd+eXIRELm1+QQ5tn1kyZDZ60NeXcwFaRA3sUBSQ/MG6/qU3fIQTppANd4PbaSsg9RNicHdC8327wh4NleeN8KZqsGSwfpQ6AcOxrrMznPDkKu/H4ILEUftpF0sPiyeQT44jVt3nQ7XgpQ3DC/1KcmHQMzOhAgsbwdxGVSEbWMJmaF/J1N0+J4lmLa5HoJ1lVso7K/aMN4GdyWxinEt7O1xyIa9J4v4O/GpqxXkuLZ3HVNubyW/6QqY2ycwOlvRMIyclpo1Zljf9+tH8VV9U59vW4+L8WdYyFiDudkjhNvNb8mYefGV9wN95qggCtEYd8dUM6HwXeceh9llzcFBnC35W68XYbd3uB22vFmLGhpr7AW5bq3+G4sgQCXDZgO92o3ypqCTATmDu46sLrWQ4jJ4Y6txGqxEoQS44tVE4jwVqK6BR3KJZ6ZMGm52NQ0e2W6scpSNB8JksyiIZvUGA71FQhOaOphymSKxLT7eeSzCIy+BDPKj7S5/DSBpx2dAxs6MQyenllCu1mruiiRios0M2eo37U01fSa3fWOllx+ZMvtZt1hu+cxmpKRIypEqo9YMDE7SZo
 5DnzfPo9
 b4xJFwuCFKYZzttq07+gyhnabSzaAg0Iw38/9EE4j4FZNGsuJZF1tEi+OjDfuw0XtUUYcCoSkRxxkaEWas7i6ni3Z2CoWm73sKjwelnTz8UTcRNhTjqwGbnGt7sy54elesgPgBa3zcXO38AeTA7E0imnnyuA2Xfgwq0l8SNcZuZOFXFJqiRiaAyGD1yYLfkGrStCCKDwxLLoRRA2LXv/YTU/iZHtExY7BlfxTiZbMmlI2OiXNvUxgBTnKUBYGY3/Yg1JegLzWyj8xHullxNb1q8AbCyCeUK6p7awuRygmfPEf3BhExWGqQ9lQfbMD/U5B9pk2LB2VTCia9hTnQaDVrNslYGJ3wWaeC81iLuWHeXMJ4P5afLi0Vm0AWQ5k8ewin71pW4/9Sj4wpnUp6f2RnkxhiZY1SWKsvWsZdEq3SUc3JY/68BLvnBVjchJKLmnm7P4I38zIf2VOv6PfmHF7nY33fX7jbTfCithDV/u3Q5G4m1XRjptd7QGvkS1WflHlsZJQd+HlmwzaOiRIsj4Yj1Ih2MZctx+FOhNblQlBWjkDpHZJrVGG/mjYVfm8e0LBrD1l+FfpLL1ku7j0gKyOk54wNT7RhB/oTB9wiL+8S3JfyuLg2m3rDJJAHr6Q/kCQP8Rm6RHQ2lh41aZY5XkJ03g9py8u5bopoDehmGbzBx64y/p05ROoANiEaH+uNSOsECSfpVwHJ/HGDFpqq7cqTjMo+udeqiKoiIVSJSEV1TS/8pvkjOCTaIHy4JApLhWldlar8oxiW6h+uQI8ztM7EbHzku5G/q0ceCVOcX4iwsJE+pVvKhovb+G+EdyeAUpE5/9PfjqkyfQSMY42lIch93R1yn3RRj1JEOPQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 04:11:47AM +0100, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 06:35 PM Karl Mehltretter <kmehltretter@gmail.com> wrote:
> > locks. This is deliberately a conservative RT-only guard rather than an
> > attempt to classify tracepoint contexts; non-RT is unchanged.
> 
> It's not. Patch 1 adds new failures on !RT.
> 
> >  - Is !preemptible() in can_spin_trylock() on RT an acceptable tradeoff?
> 
> No.
> Pls do not send stuff straight out of LLM that you don't understand.
> 

Sorry I tried to revisit this after the stalled v2 discussion and got it
wrong.

Thanks for the review.

Karl

