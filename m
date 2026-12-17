Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C85E3606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=tflpTu2c
Received: by kanga.kvack.org (Postfix)
	id DBC676B05B1; Thu, 17 Dec 2026 01:41:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D942F6B05B2; Thu, 17 Dec 2026 01:41:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C82566B05B3; Thu, 17 Dec 2026 01:41:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A0AB96B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:41:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3449B80219
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:41:14 +0000 (UTC)
X-FDA: 85552528068.17.0652E99
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf08.hostedemail.com (Postfix) with ESMTP id 59012160009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:41:12 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tflpTu2c;
	dmarc=none;
	spf=pass (imf08.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797489672;
	b=BMI+/a3xt4pd7f4Eircj7h2+dIeGS3iu9m0fB9iIENRm92BXLwX6iserH8z5NRYCf7auXI
	cZ4r0oj5jFsZisZUHD1HUwC0zXmFK95zmoBvZ9wS6j/PzEme6fp3FtE9a6juaPvvnD08Sv
	kKafRAKSMqq43lI3AFi2svNFlrNwD2s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797489672;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
	b=RC3PO70VIM4mEc9VB7Vg3OYF74CtUjPU03LKOiaLops7b61cS145EVC5pZvY5cPTuYzjaS
	hVpzBW2DXhvwzkvoUeLT//5Nu9BRZNBSto113viFWAB002fPq7eIsTwjtljlTWQHCODjkh
	y+DGMICTiblrtzgW9S5nId5UO9peXfE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=tflpTu2c;
	dmarc=none;
	spf=pass (imf08.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.173 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55f19d45cf4so5730781cf.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797489671; x=1798094471; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
        b=tflpTu2ccA1xga+XKp12CjF5DOhaPT76GZnrkQ5fZA4Vwq86nbmQLejMQlkLkV5Wla
         epy9zubCMYgQEXZI2JCS4/ACChWk0h5BSnarBuv+5xDjhkWNcmxtPt257bGN5SNRW4ej
         qyvQzH42S0Pd0M/JjxoRHRbl/VeMq4gtaLR3eAJahiVr9YH1BK/AIJfdg1O+UomtI6Py
         C/VojI7SDpPwanvi6mk19Texot8x1FRlOqnUkENpDKI0L9U0Ys4wW/nL5QkQ6e4kRDWx
         9jt8lwRUnMXZQx3de2DvT//47Mn6EwXtQXQY+1C5r4fyYJgmd0v22FFn0Zp+NfSTDnVI
         XdRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489671; x=1798094471;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgGoOwQcjqS+jWSSOYIqz3wbsEJv2Uu89x/agHcNJJw=;
        b=HL5gCGy+1ZL1vI2afcNu+NV72JLDlUrVsvxtbhQ3wHQaTgMN7PChxyFCW3DfyDBocm
         tuJk+daMsfyUC8SxhElOVI122QrR6pIH8G9Nx/EY1M9DIVsIO1gbkdVb2R582P2Cace+
         FIHnrbtUa0elHP/ZKSvzeIFmcCDVDwj4ZJ3v3eqg55hb5FGXriEDLXo1ljRWLM4biXMj
         c+55mvlJ4DYtH3dLdAvSqtgyS/D1tsPlFYeA1E90DpFSMWdgKNtV/unj6x/B9QKU1wOt
         oyM1v74D5aDyJN5cZ5jU4GsCsEP4rI2IamUqulxedvzHZPIzDGExsgmIO4aclqQPO+yN
         AZow==
X-Forwarded-Encrypted: i=1; AL+hErHqgMHpOcOyAWrShUvDq00zygyaborQtTeuuwI6Tb1w/4uUNBcRDrTNSECnHGxa4IAWhfiGe8qLRQ==@kvack.org
X-Gm-Message-State: AB4q+uHdBhgX2jl5XXHLXOQxnUmwNadkibr45JeGEbjLZwHl08KH1wUE
	KwrRts5rozSdbdw3BY0l+4WcdT4ffBEWstjz3bhQ33nFLtE5m09cr0WYgqrwKDaVnk8=
X-Gm-Gg: AZFdTZfBWJoO7nI6QJn0HYCoB4IzdQJUVIl6fg0fYKYszns+FZA8wxmsxFjNuDV4JFP
	s/FcwKCMF/d3V0ApGtUNCg0zRr7uHYu5K311DzS1UfxgXwRNxuocdu0r1KAR6GcUUIdq0V0Q+iW
	KNrTPchZIEPSfZFvtbgoP2P9RNtFctEzaM/5Xkue22kQSTTJ4SMcrl3bvR2MumQxQ5wPXH7JlL/
	DJHoR5sbcy54+n7UhaNWADkfpnMPKyxdEvtVENSpCz0dUivsEicP1y3+vTX+5G2h0yuGaL9480e
	iv4ZACc9tBE/k/pEVb3ym0BonGSwIDfW789vsxsH5EBEzWW6pjgvPIuWdhIfOgPBpDhIzzNJw88
	OzCEJa0wBmvylEbhFc2SvHCqgVtrsClSnZrq3/tOhOYst3bA191Tc/bVifz7KTvAeYRLshJboTr
	xWgRgnHn5V25dZRwxiWp8Uos6IEVmYdDoSxvl+eDe6wEM/qXaRHDyOCzZM/GBPrr5S2e23wDlgj
	X5WIh0L4N01pvPE0ceeMzpjLKV5duuHdakDJ4iloigcNaPiS5CU3B2FMwlCakuTxawmrX+/RofG
	lCkZSp6dzYWj21OYjVYzN0MWIe9vlp3DmUPnUKRT0Gkn+7shHVeWTZNtc+2i5mRVVr0yHjNyPXa
	+DE7TVXQaJMZpHd01FUc5mY1XhqE=
X-Received: by 2002:a05:622b:307:b0:560:44f0:a902 with SMTP id d75a77b69052e-56050ad2684mr8927321cf.60.1797489671500;
        Wed, 16 Dec 2026 22:41:11 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm37479981cf.19.2026.12.16.22.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:41:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 26/28] mm/mempolicy: make mmap_lock waits for write
 killable
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-26-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 01:41:09 -0500
Message-Id: <179748966985.2329398.7316982823145222031.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: jsbzbwsm1img7oq8iaapm55p8sy8899c
X-Rspamd-Queue-Id: 59012160009
X-HE-Tag: 1797489672-954696
X-HE-Meta: U2FsdGVkX18cwUPs2EbK/m+Jwp6XyA9WWoOtuRB5dIC7qSjLk3+Nzt26Vdr2PgIiWOcfE4qqM8CYIGiLG5gEIQoix36A0a7bLfI4YLWeLb44tUELuPA/DHJIKPUqbvhg8bDwUMZY5RMPOtaLcWsp0W2Vk4ZZqKtLBaXKSPrC58QnUawXCs4lYDFXjbMExswBRuhfKdbnzfSRCABFuVbOjfpiGxC/y+Kb6XJiG3t1b4bFZ8Cj1Z6LDEifrpg4Uu+BPfO8VVeW9pDfUJBGzsaVpeGAuYl7G6xT9zpqv8gILb8qM77LqZ4OnAI0O7goTCvLU/67RDuX3HrQclSB1oIfyhXZQ92Ne93wOFlWacZ9Q8MJOf9VP2aaX/Y3RYhK5+RArfx8gHRQfzUa3FZ1eHt1Hb9sCzvu7c+yz/GBl0N5qAfF1B4XWjmgB6Uj+W3BIKgDaFst5RWRFu9OtRVbujVitP7Elg3EzxyNDBdxOsVSfC5Sbu3fZMiczd+aYf1Ro7g8EgofbLpEgsjmNoEkshJ/7aAAyWNBpr1YfwxatVlXtVNfZ4aLsZJmS4tlDqKO5trFRJ7MMj2HUmmWR3hgQ2iUxyB1SOj2wzzybBLftp3jUuG5+HTPdH3uFQspmPDAAVQ6CvYEB6taX0ZHQKp3Psh2MVMdtJYOGo/17ovoAdisynv1Wq+e/c7yOP3OozyJfVc8LZJbL/hcYiwVTc5VDP4C2B4fBOGRcCOcVkUmCiP1klWejdnKMD32lAvJCp/i8AdhNAq8s3fWTlBUCc/Zal3TyaHd0HDGGH7DHgnnARd7Hhy2lZADh1X/Z7X9aHs9/cF6IZs/4KHfYsxTSS2FyeMIrifrKpGhXgXFI/7YOYAtpgDQDBznfEkX4hwZRCC0WZKk2CB5HAxRVp0R93eQNDUabjouvbV8yiRMLv4UTOMdtb2sAuKp2XIyZ7+ZvGJ9iE84zmfO4shc+gXfYooKzsW
 diqD9OEJ
 EQp0/WhAnugaDiMTZoZSrKHuwi53nWvdl6VEX9QA0rVEwijJPMeL5wnSZ5RLQJkHeDrzKACnhQJcwR2pDaUWBHJogu+7EEdlJJc8yMV3NJ3i02Z+dcCdGN5CNy2nMe6WVkzJS6NfWeTdTG0l6e1Q9XJUMorAa3DB7n4J/z6eQIgRJ2DWpcJPwJnRqlELQAn41uehjbiSnOnY3fWZwqY4jplr3JRBa0euqlxHiDLc4p/kJUNLEex4OLd/h2eokDEQxuEvnoncgLW4KqMfYz4/dGDUaVY2eicJejxXZfNhKlhYSBAgSo1UzwmhwojGhJ9qzusP/+BoT0yV9s11BJcw+i7nGWvfMSwdZufLnmX5S37t784bIGzWG0Vl4bavubiulPmwqDbd7vFwoSbNo79zNg1GUOC2tR1jpIUG+QkyIojoqQvVCzTz1qWRdKoZCbujayY4TmcubmV0RzoWsFOoTZe8r77niQ92zC43aihN1sLxDQpdOel7KLocLiIIz05g6+DqZJ3sBQEeSrOw5ekgWQf4alWDLeUdPwyerepcHvPUch0GgF5fv83qgtshrQIc8FaUs0ugnCrKIGlZ4nCC95pnHUzH+hE23216fcqGp+sn03BmQYtLY4GMEha3dwb2jmkBgvB5nwOVniJA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> The OOM reaper reaps the mm of an OOM victim after grabbing the mmap_lock
> for read using mmap_read_trylock(). With a writer waiting for the
> mmap_lock, mmap_read_trylock() fails.
> 
> However, mbind() and set_mempolicy_home_node() wait for the mmap_lock
> for write using mmap_write_lock(), so killing the OOM victim does not
> stop such a wait. Consequently, if an OOM victim waits there while
> another thread holds the mmap_lock for read, the OOM reaper fails to
> grab the mmap_lock, and eventually gives up without reaping the mm.
> 
> Let's fix it by using mmap_write_lock_killable() instead, like most other
> syscalls already do.
> 
> This has low urgency, as it requires an OOM victim waiting in these
> syscalls while another thread holds the mmap_lock for read. No need to
> CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Fixes: c6018b4b2549 ("mm/mempolicy: add set_mempolicy_home_node syscall")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

was trying to figure out whether we could make this exit even more
cleanly because do_mbind() is already kind of a mess, but i think this
will do for now.  Not a big fan of `if (!err)` but it's good enough.

fwiw i was able to reproduce this pretty cleanly with
set_mempolicy_home_node and SIGKILL, but it's very narrow so yeah no
point in stable here.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

