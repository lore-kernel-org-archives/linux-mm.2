Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0356B60A2604
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FK+S01bk
Received: by kanga.kvack.org (Postfix)
	id 7A19D6B05B4; Thu,  3 Dec 2026 14:11:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 751256B05B5; Thu,  3 Dec 2026 14:11:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F5D36B05B6; Thu,  3 Dec 2026 14:11:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8611D6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:11:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EA16D140868
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:11:55 +0000 (UTC)
X-FDA: 85503616590.06.722EF5A
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	by imf22.hostedemail.com (Postfix) with ESMTP id 26A02C0008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:11:54 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=FK+S01bk;
	spf=pass (imf22.hostedemail.com: domain of jeffxu@chromium.org designates 209.85.216.54 as permitted sender) smtp.mailfrom=jeffxu@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796325114;
	b=TgyLd5p8GAS/oizN4MoWoUUpKxnfdg0AosAxEZKJs9qL8XdWahRC5Ug0X2GSz6o87XAWN0
	fH0I4ZGHdPUPVMOOvlWyEcPHR4Mz7JdrDldUiFn8RuqeFjjm7Or5khA6l4ux+UgsOqqtV2
	uwhpSC6Ak1FAaKTsAUHbF+lwU2riXN0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796325114;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
	b=Yo6akMNulx2C7JhY746VCwoa7miQnaK70H0OQcJNKXNu5Q4lhmUeliivj6qIFKszM2C91z
	5JXu5ddojFbmLbSgluIdZAYAZ2z9V0os0RmC9NGBlCqSL3jJFT9wVdBojv4uyjfAySIQNs
	cA7kPTbLoZ5yVtIMEn62GOqamfXDndo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=FK+S01bk;
	spf=pass (imf22.hostedemail.com: domain of jeffxu@chromium.org designates 209.85.216.54 as permitted sender) smtp.mailfrom=jeffxu@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b3f9cbafecso17442a91.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 11:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796325113; x=1796929913; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=FK+S01bkrmNqGGROBtD/TS4z8CRdaV/e52jaF3jSxSXP7AMnTKpGDfxeFjQQNnXmXl
         PW+0hc2XWMlMjwACpZXYPFWk9aOJrY2thymcPGreagv9P0U48bKzMQa9y22SQTGreFkR
         TJyITBpaXe3C+ZWWJCgAT9bTIjBidKPc7A368=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325113; x=1796929913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZD07EgU87As+7tVLAb9lW3MtuxDT2jefkJ3sVMb7YLM=;
        b=IyTjvq6Xy68pZveTQtba8xLQvz3pmWOjRt3v3orpuKiRXH0Q/3wO7yOLWCm50hB9go
         FrEA2e8dh8rFTVlk3/5iZ7i6pz64nhy7cVZVNNFV9kZTCIeK6XajEV/uspT5DlOGRFWS
         JIfiWWVw+uBTWV/ORcJPvLM3TwVE/trS3Iy2GoGOkP83Fe26yE8vaE8MfjPPDRCTN/G6
         xLTDJGYlHHtPCSk3Xne7kFeF7xRBFx4Kk0Mw0XRCYWANa2IqR/PcKi2hOLrmungA4Syh
         Jli0qDH/3tNMa48TTdOW/0HD1P2GjYtKbOvca0xUtUGeybtJjeMvcohwo/Wy7K/Ejfcx
         X3+g==
X-Forwarded-Encrypted: i=1; AL+hErE9e0HvQKzKFplQHxKQV1hQPboI6kpNO/944jQBRLyoHUjkEX644Kuot22ZdttqloGeVyy3vTYSsA==@kvack.org
X-Gm-Message-State: APuU4Z/lQp45NKIMJNywaL272NaY6tjr8zcTUlA2Bud2s1uh4SHT4kZq
	vcH8WOBj5dzQdQhMyE8YsiS9/adqrbojyCUnSujJJDhLeuaQlo2qObMghSScCYl1OA==
X-Gm-Gg: AZFdTZcIU9HOHrtj+Ty6nnJuDcF5uhJvOkI/Xeu32Abuxwg/4Bzr4LAEml3AS1qWI/r
	Qm2u62bnDUSgx27WYU10ShkcaAsLh7dmO2DBffDvtseuFZu4JK80KeHw1XDJTGXwQ44BGO4V3eC
	QQHpYYUp657XjKroXqzb+kdUgpLoVexSP+fJ+EdJv5FlmFhXSXCiEe11Pymx6PKZA2vAsZFG6dO
	R4PV2Lz5JbNp1d7J8QY5UJH/aWsEP8qSlwEQCmTpNQrbPNENGaLOjhUXPLF8vG/DXfF3mIi55bO
	oPLaUYtXrrRcw2xj3JqAI4AG9VoA4VTwVfH/9AIXgr+BB4X9J63WQNfgUdz4/2KLmUb3mp65FNN
	FSxBMsD73mBBJhIll4m8B857OXyYFm31Z4L+Smx43AXHKeH5E5+wDsTTxHJnFWBDorkmsrYY5Og
	87f2e15szOuS9CrG3Roo9n9bgiGOvBfCecpMYkNto9sjx/iWT/gvhSf9S4auvWEKp/oh/DjCY7E
	2cka4l7L7vuj4hjacovAM1/HqP+vQSPe6ufCw5TlUXXXtpJZcMESREEvb/ajC481CQAbGQ2GbwH
	1h+R9EXNazJ7Rq872Otdf90epv0q9U0TDxPEfaCJbUlxRzU+nZeD3FCgF6Z+DljZRVw64A==
X-Received: by 2002:a17:90b:1b02:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b5ce2acb97mr3990474a91.5.1796325112897;
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5ddc732b1sm92256a91.16.2026.12.03.11.11.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:11:52 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu,  3 Dec 2026 11:11:48 -0800
Message-ID: <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org> <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org> <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8fck4cg3be7disaz6qkoaihxrejtctrs
X-Rspamd-Queue-Id: 26A02C0008
X-Rspam-User:
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796325114-294644
X-HE-Meta: U2FsdGVkX19lBxCFT1Xneve85eGEdMUTLhMPo8qTq8GuAt5Pqt6g2xpIMIcKWb4DH+8QToUlzfPf78cXVhH6O83jtsZoJz3/0ka1FqEmN0VPkTHJljX6prn3wTRIPzxTQYKsFatKVW77k0H85UNYsx8A0M/5+UbVtZGMugLi/If9BhwlKBtGticLwu0HP1um3IzFlRCFLQ+byF+seAAuSN6SXqg+D8Y8yTdFAgSpVcKXzl8gqVyWrAO/w40HziVVIKOFDmTvPiYtCkwvYAek+SJHT+k1TkVyHZOdAgLnVb0clOkIZYaZb6zPFcCdOdAyYXx14qc6Fndm5f752bHdbh2g/712ga5+KG0gEiLYixaqV1YUvF6FtvqXT5+po1ww8mf/KrkRX9UhBmIkeew3X3AxYGoWhE6/k/dcDnA4gqe77ZFctQrdNKWUxTp1fEWUH2K9KnpCmTOljGcKRjdIc3agROp65MgAGxb8fYue9VULgiuu7BGZ0c9VElmq3zT2lgUh6UlXHiGCmHyYizBMdBpyCZQBJnnPhnuTn7FSYsmzkiz2lITWexE7wgvKJEWFbOPd/4vpc2b8G8MR3DowQ++0Z+etSXtzRP5CvASB5XQ5dPPEdylYpwL30KsPnbg+dErm4Oz24xy1CoxlmYuPPEokVnelURtI2v53Q6s/qqFOF6w4uXRl2gV6tIFjVRbBlfQt5XywVcOozVxpX42ERJLC/yRsluO3ZT5MXBUUh2fqGbS3R+IertW5WaaMWaRvlPgI4bVXbTidYRdmd9tL0R0+/yrf2fzH+spkgsyjWQrHZ3ZFo2pShpWAfi5/nkILXuUqs5sPZRFBkG8Y3MbdqZmYsy0Cr5kY6Jkn6Ea9HZ8F3Q85oDyUgtEqOyHnhYW6Pz0sgvwlZq8Ra9lw2QQB385BYOa62f2Fl9xvLvsYkhIIBJyZIwd31irN9bFXvwR+JbY+oCsPyIfelFuh8Va
 wSQ2z8WX
 QEWcyKKr1bkuPXE6QkeP7zL/AFvZz6icm5etHIlLgk8di6NJjt6wbG5LKeROXw0WgXRkcupsoEVdBv1Ott7HoTkcD/yuqYG9xTzWg5v/swlMr3/AgkvQ8kxw6eLwAVbMH914mWRPLRkUlPI3lug3Brxpb2x00Or9LGYgi+EKWdrQHZ9eDrNQZeumoWTf8Y25VilZE9JEYL011Vz9a/jLjAePQ5xgFCQJjk83L+G2kKHoQD3pOADhrkLC1zZRWst0OubdELHXf8N/kPvEiuRaMVxIrNxW1SUK17Z/lH2h8gFIffTKtPvwhRhQ5X8VHRCxPLfMxnptK/sWqDHDIlMcIfIrnNqsvoADv4688GRS9D0o2CO+SH5uMgJTn7E2G5iavbL3eoOjeEH1OTSvcUg7/Z8O8ujme+GN4oiXpInTpPUGDYzjYb9WT/x2WXjf5r/w0B762fTeovZrH4v148+QNpmM8PUhnv8Hz1Fws8Ftjr3QJrt/HAIs9pDezt4SJwWf4a4dVxEKOatMxhlREe2Yf250VStxMc/six58svzendltKuW501KVp+0WmQQ9qtXl3oXmy+ScozAl0gmUMUWdlDEXpay/YhHMygPQD6vaC1W2QNkpSJxHb2vLhCdv71JeSYgL9t16nsjZL3Rc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
> Jeff Xu <jeffxu@chromium.org> writes:
>
> > /*
> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
> >  * free. These pages are meant for userspace data (e.g. anonymous and page
> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
> >  * and tagging every granule on allocation and free is expensive.
>
> I think the comment should say that pages which user space
> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
> is what guarantees it for these allocations.

Makes sense. How does this updated comment look for v3?

/*
 * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
 * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
 * free. Pages that userspace can map with PROT_MTE (such as anonymous,
 * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
 * otherwise userspace tags will mismatch page->flags and cause KASAN false
 * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
 * allocations. Skipping tagging also avoids expensive per-granule MTE
 * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).
 *
 * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
 * pages via page_address() or kmap_local_page() use the match-all tag
 * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
 * Callers that store kernel data structures in these pages should not use
 * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
 */

Thanks,
Jeff

