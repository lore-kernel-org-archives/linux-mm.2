Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45A66606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgztWoMu
Received: by kanga.kvack.org (Postfix)
	id 17C086B05BA; Fri,  4 Dec 2026 05:43:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 152D26B05BB; Fri,  4 Dec 2026 05:43:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 068E96B05BC; Fri,  4 Dec 2026 05:43:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D81966B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:43:50 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5E010160311
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:43:50 +0000 (UTC)
X-FDA: 85505965020.18.9FC31D7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 808F08000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:43:48 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QgztWoMu;
	spf=pass (imf02.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381028;
	b=xn9hStf3MiyJcbxDFPtiUAqC2M77y4Qq0BHC+qejlgYabsnjWTS6sAHE7bH4zQ94n0N6NG
	30LhgCWV6Mx4ajSosS8IQxdZ7rOxmZAZcY6c6nKPBm8qDMGa+f8BVGjuddbHSyCfmV0Oxg
	T+k4RiVdbHiNkD/S0ZhfGQPgYXKng1k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381028;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JimP1GpWIFykNDj/iFOmJpWdEtl/+kbFpAXjAmNnxpU=;
	b=P8SX3Zw9+jZa6bL1bDnE+Rr/cCJNJ6yPlEwgz9yeeh19w0hv6CyKJJpx/7yrQ8iFJOv1Py
	5zvbYcJDzm/eOyLfAWQ1TR5x7ABDt7+rghotS3VVBYNL1y/Ag3oLbZJoZOc2IxIP0C8Mod
	wda9ZWgCXcuGN/e02i/yC92KWQGVc1A=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QgztWoMu;
	spf=pass (imf02.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E37E62DA2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:43:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134A41F00931
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381027;
	bh=JimP1GpWIFykNDj/iFOmJpWdEtl/+kbFpAXjAmNnxpU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QgztWoMuyY6X/xQ5kDv+D3d9jZAwYEmtNwj4Kx+brRaM4hnjn6TmoBqw39trDwacm
	 vy0OAUw761nuVe1f/SCm0Onh3Wz0TVUx5wwMESM+SJAvdA2oGzmNHAUtoT3uCZgaza
	 jF9oa12JWv3dJInH1zhooKP/osogBjXxiUoSMHq3kV5I7gYXBLubdRsKXEXtvPVeBs
	 OhbhzmCdUlHwkfVISX6E8AIIAsnpbed/5g8rdJW5nW1MNpwJxEnGPzCT59jX/MtQO4
	 HWfuuxpNnqbFuo2k4HG/56yuN8YbFSbpjDbxWmG8bMcXssHoHC/af19bg7ezscpmov
	 EK7I3S1n5W7+g==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f269e335eso92967685a.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:43:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHa/+0cA8VdJXbZn7YxxdrrHjyzn5nyqUs+Id++F2Mm0mb2gMTHG+erDCo4lLCW8wKJcEAgeONRCQ==@kvack.org
X-Gm-Message-State: APuU4Z/U0pVYbZMKcMDrJTKdB+OFWb6wu4SlJhXKNvdX9Zf7/1DOKc4f
	aFMBTjdUS3ROLWUvWUuQMyzCXMi0eIODa7MwPbyrWR4vKE7aaRWCqY1dHptotFK6axM10GiZB6O
	i69XzlDqciW3fa5Y3zs6gNjhDCWB9GuU=
X-Received: by 2002:a05:620a:1a18:b0:93e:869c:43e2 with SMTP id
 af79cd13be357-94a82dee1d4mr220552285a.50.1796381025974; Fri, 04 Dec 2026
 02:43:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com> <20261204103856.71027-1-wangzicheng@honor.com>
In-Reply-To: <20261204103856.71027-1-wangzicheng@honor.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 18:43:33 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
X-Gm-Features: Aa3M54rnZWEhDX-5x_s4jVc6RCFsEA4B5roEtOUhP873RJNlSv0g9FtqQG2Z6gI
Message-ID: <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
To: Zicheng Wang <wangzicheng@honor.com>
Cc: Chuanhua Han <hanchuanhua802@gmail.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	tao.wangtao@honor.com, zhangji1@honor.com, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, liam@infradead.org, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Matthew Wilcox <willy@infradead.org>, 
	Hugh Dickins <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 808F08000F
X-Rspam-User:
X-Stat-Signature: 57ryrk3i67somq174qqdjmfhpcqp1jgh
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796381028-73222
X-HE-Meta: U2FsdGVkX194/byXr4ji/vPz/dU7U8S+QphsUeQjGC7jzdxqEfG8NStYqxdLroe7p27XF2cQlyn5COLSYyIlEPloev6NFww2t/svqplciyhq1e4HzSbhAOu7wKaTqgycrcMhPAzhBZ2djt+BpK6KAMePSjZQEDg68ACPS4DhguBg60pbf1wwDA+j/q565XBkJiTdMBkfafnreA/02i3QbYDYYL7AcRbDDMfP97Yyxgxjp6uWRTk+2IZaSCtfh36Fgi64xLP6x7Pn3VLY87ychmZqa1XNtH9iwD8xsE+Yq+nf94803wSo+M5RIH2eJPiZPJvxZcKGSZqmXJ4Vl0CWy1VYyI/e2h/0NI1haJ5cvO4MGdL8Y10yojDDiac5mE/+0UO//zppkIP/9uv3BUTiPAJBKrdfJZBcZwKuJ+wk8uh8TdJ8a+GKv2SYjqgo7sVzOzN7dJeunBqUyOR9xc5TVsCjBnJw26eRkoH1vp0F/vZC5Clk02kRX67nBLGw4/uQ9g7IysHrai7H7ctHcZV5336WL/FECPTFORxeRoYSDY/Tkotb8oGqjn8duiTNwjkx3S7uP8x3ssBp6NRDi0+QhHQTxydZF5G7bYRZ2IKkslHb9oUbUe6Yq1toUp1Jn35uI4ihS080Oa23ErCMAd7H0vHzVxqSQrEECAMYWUGCdZoIKngUXNbIv3HlpuRWV0PAmAX3bUiVXB6mmuhxn6HhftgtgBpsBG5FvDrLyFNo4z1XYJUlQWAw2MS0S4jWTEf38MEvKAMVisOIKZWC9ZNTpjS+AWM4p5dHRTvFRVPxTGw6QzwYWs5rn2ocdBZpW9F7TDq60pmsrrqHJj8fYMtpkQUQzqLG4bhURByba5gt0wuz7bfCsHYMCk/XXbk/N0gTFAzylwiY5Rer/HxMWcyUBbvX0p1kBLeG58p5o18TkiY5Vsu78GTdnPZkUyuiArlD60E2I47b7k0sjrnv6tO
 WEammuLE
 8r0t8R4vm3RFdnyyFzSQXLU/hbLhaljnNL65VTZwEVrJ880tZoPfUGKK0bT2vyFC9+/zvlb3tUzcbyOYnYhsxEWqjEI5LS3L+/30ZpTBOImhZsRSlSpLFDfJZu+h3C+f23oa4ixoldK5XyMsOMk7d+p8/fUu8R3LwCQ+hhURZDbQ96rY66IiKYMDLTZLLxhJYxUeNCb4XksHiUGBK7Ww388E7qCTQmK/BMUxPYwrdSQP7tCH7LeqVEDa8TmwibuxXQhfmCibAXrdxrKiV2eSsBxKLDfmfPpQQYy+rnXxv2RSf17S649sbif4zSmLMay3VcKJUT4fYKTipBT4A3EcVnW6JI3uTeut7KCgIvpG1o0InjL0iEYwbgZxQn+Y4DX/pmgbQguLaUTfeK27NrLFrknnZ/NjFERdcggHqQgzqaxzBL1LF1xyex+tzGAWmFJgJbuKJOlXSIU9HdywV7CwlMaRE51MNxcYqPxsokSkK331yYwMpPxIZhzkn7CeZLP68ELjNs8QU+L88zMu/O/EgG1/VqgDKLbzq3QTp++41iTt5EjAbNnfqltjibz1thMEQj6ON
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 6:39=E2=80=AFPM Zicheng Wang <wangzicheng@honor.com>=
 wrote:
>
> Hi Suren, Chuanhua, Lorenzo,
>
> We hit the same stalls (140-250ms mmap/munmap/mprotect waits on
> SurfaceFlinger and Launcher) and have a measurement that may be
> relevant to the try_lock_next_vma() direction.
>
> In 3 dogfood user traces we picked for this problem, each with janky
> frames over 500ms, a direct reclaim task doing the aging walk holds
> mmap_lock for 140-250ms. Over 99% of that hold is spent runnable,
> waiting to be scheduled; the aging walk itself runs for less than 1ms.
> Each trace has thousands of direct reclaim events inside the jank window.
>
> A finer lock narrows who waits, but not how long. The walker runs with
> preemption enabled while holding the lock, so a round can be preempted
> mid-way and the lock is then held for the whole scheduling delay.
>
> Since the aging walk itself is already fast (<1ms), could we simply
> disable preemption during the walk's lock-hold window instead of
> changing the lock? We are testing a ~60-line prototype (no new lock or AP=
I)
> and will send the patch and data separately=E2=80=94mainly wondering whet=
her
> you would prefer bounding that non-preemptible window at PUD or PMD
> granularity.

Hi Zicheng,

Disabling preemption for 1 ms is unlikely to fly upstream, as
that's simply too long. Now imagine 200 threads doing direct
reclaim, each in a different memcg. That could result in a
cumulative preemption-disabled time of 200 ms.

Thanks,
Barry

