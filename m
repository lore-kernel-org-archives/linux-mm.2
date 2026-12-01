Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50E3F606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Z123gCGp
Received: by kanga.kvack.org (Postfix)
	id 0BBA96B05B1; Tue,  1 Dec 2026 08:54:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0947E6B05B2; Tue,  1 Dec 2026 08:54:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC5926B05B6; Tue,  1 Dec 2026 08:54:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C2E536B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:54:45 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B4B2E120E9D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:54:44 +0000 (UTC)
X-FDA: 85495559688.10.628EAFE
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	by imf26.hostedemail.com (Postfix) with ESMTP id BEAF414000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:54:42 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Z123gCGp;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796133282;
	b=iLv5jOvZ7VCczPK24loeSn279ZuR61T3+X1oTqcMdVajbm9Q8IU1aaP2a1D2+4mLBvz/bF
	V2cWclE6iXudL3gNzOgWPo9aWheSm0bBGuQwTEy8QBMtyISpf5RvHVRFD9btDsCez2ywqM
	ynJjr4nIrF7eSuyA9lTVnWwWw4R9TZ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796133282;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
	b=mXpuXYfdYTc4t7X8anpFJ4NCJciUV4+EljGBALVLYd3Zhfi49mKAyPF66rQyO00L1GxePY
	zwfNJYRbCD28zMQ+A55sxlsih87R+3RDnCE50475UrCVdKOiL6yLsuhZRsBUdJxjsyZfgM
	nMkJ2JmM2zwbRw6ad5afiBKdsNbUrVQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Z123gCGp;
	dmarc=none;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f20c3aaa5so969041485a.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796133282; x=1796738082; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
        b=Z123gCGpfr5Fgd0KvMoDHNnMx8S9CdnsIV+0kEdpctFskaafofug/11VVpwxhugVvV
         /qR7AbnPaNlY3TcJsAHayTy2X06cNH7no37GqvAaq+ZonqN0PFBKE71Yc5aD/5f3ivmc
         PDkJAHtDwdK/Uz76rIPR1CpO659XsA9Kyv/aOOn3V4Rm4pG03kL6ByGCOG/EbIG7Osod
         SBCCG2/CcsPhZiqDR8qdADO52VeA4TnaWcX3v5rulm/OZfSBglZPUM6nY29WkgtkzG2C
         XerGH97ydz8VPUoCsS6i8/WC8tL2AgdfSTWafiL/2HorqnCns1GXTB7fkjlK+dAhegkW
         x45g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133282; x=1796738082;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q76tL/2AaXzotuKPUWO8woY2OJcOaBVsX+sIzjFORwo=;
        b=bSbHgCrAU6QWw4g8OEad4xifcTb4MXCy8eoX1XDoaexfhcSSKxDc8CxT7+0gFqBKoH
         e+wg4gKH7s6od3xAUB/ljc/4dMPF5edcRkMliXsqAyI7ngsCKr2uwxr+5Hwy0aIs88k4
         Vt/pjaoqdLVTt9A9jefmUmQDmn553OQwJWGhq6rNz+big/We1pp7wUc7oIQ0R46/xSG5
         9yDmpB3ACNBu66QvTFEazYJl/EopoDXGLM1VCZsVcrC8XH+oBo/LBfS55WZXRxtUZy9c
         OAu3RujKAHhdn4ZU/HDmzXHtgYSX9VtPm7WBOFwaw3/Iew397y9rCyDXpPbVKcRklPVT
         7HFQ==
X-Forwarded-Encrypted: i=1; AL+hErHpGuhjQMeKSTJ+AgENrzF+mzdZdyRQCSHdSFS4SSQ6YXRtwIMwmG6jNRujql79xHbTJS1+C+HO1Q==@kvack.org
X-Gm-Message-State: APuU4Z/3K6nqKEY1bf0pZi47CoYI55pP1Qzo8t3/9VY+cQeX3dJgEIci
	CrCJbSjgjB+Ae7PdQ704Q+exWwjlHQdcJ4vBjqaCHj7/lqkDx2fg0ZNACf5mNipE+OQ=
X-Gm-Gg: AZFdTZcgZPasPRqMHEEBls1J6BzRR1HLv1oIK+yb98IQBM0yusHr/YO9AEV4Ll0K1mm
	uZ5HBZl7zUYTUdwmpvH+gfKb6rrka9wL092YmLTSXJ+R3jrOTiYbN/LZKh+v0wq7IwjBF4WN+sQ
	qQTYbbJV4Q+vRwo77lvNtV2F6sHIr7rHv6Ct/a7jgqGpT0G91QQtkRRWPNtZvk4w41xOpHo4TiV
	6RE11+UBbE1oATTcJwIX/CvGNUcYBH39leDW/JpiSv9OAnpp2s85ZrYShVKZOlj4SfSofz8QVnn
	61cqs1r4VAv3cj11Qq6mqT141IOO+dPAQlJhtsXK+NJGmQCWIETs95pLIbWN5K4yuuI+6iG3uZa
	H/VgtXg4lGqHrJUqogPG6Ay0jiVTtQPjOMuCGtG8Ny7WPRXhHBJmCklLhz2AO5Qf5+gpc23rdyf
	6x5IgyvsvoNT7xMAMvSCv3vbTP1TojmnPDESY/azwx+mlZkgDcjHfRm5eL1Ct0tyjEqtqPyfKwV
	kZyCGCbnUKx5OAly2wZAv+j8yYLVf4dnXWtybicrTGj4vmZQUZjuuTNjrXR7j6zYkqA7AKDn3l+
	busAV1+AS/ucWLbnelobAOFrtrOP0EtOeGMNn1IpHlEKQPyM1TjKChXwltRp5d1DFD1tckdgBiG
	7qdXsU/8=
X-Received: by 2002:a05:620a:4591:b0:93e:5060:f929 with SMTP id af79cd13be357-949ba9b64d9mr6709455385a.19.1796133281824;
        Tue, 01 Dec 2026 05:54:41 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4219c4sm2840947585a.41.2026.12.01.05.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:54:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 20/32] mm/migrate_device: don't collect secretmem pages
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-20-f66094116801@kernel.org>
Date: Tue, 01 Dec 2026 08:54:39 -0500
Message-Id: <179613327963.412063.14270849401121185844.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: ny8hoq3n7ujyuwot3bc5kateaq194akm
X-Rspamd-Queue-Id: BEAF414000E
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796133282-301330
X-HE-Meta: U2FsdGVkX18dr4fnj7AwutPGdzpjj95MGmy1YhLtoYskomqYzzTUKd1qk2gHU71bmMUYFK1Jw2zMI6hIBgOYuK8qJx3EZWiVo9CYjrfd4j2cYSOeN37QXGBC3MhPuY0JvFgQlw8I5HHCm6QLDytP96Q2xPsrN8yslKp+RjGY9x+kxzoQj/be+dO+muE3Q99TLQK+U+ILsDtoNHW28afI5EQ4rTlrzqDc/cR9iJDhjdd7tGbiqf77QssYO9iZP7e4/uofhqryE5smxcpNRvkKH5uU+kgJQlNOIDZeSoDka1zTuRYMfyIPp1acEfyrT7mpNFMjlj3PKmics0o51U376QP+EHH3nzM6JAh4VqZRL6F6z6RCDZlQC5gjn/Y4V4RRIZakD5/YgFP9FpUhV0DGGJL/8nZIf+mSoCUQDkc2phBoxxpc51UwbJ7/5udz4cCa0TqIizd11v3ojmFMj5erAXIcNQuSAQH5NHhPInuARJivfvE0bcJjw+RntYldg8mSJNoK/be9VM+xDQr7FxDZilD4c1jGsmRsm/TAbswbYhRic41HS60uHnPtPYkAEELFNSFNA/gDtVJJhJhuaO11KjCDkYp9eMAVsDRBP/agoA3bCEnyMgXoNLqNnbJ9P8FOjYW3m8bIkYHnDEwH/7yeKzlD1RnBuwPJrpwZxAMwO5kdYpCg4J9t4DbM0izgLnEmITe2kP2XOXtQOXuTSAAKAbwWXG5iuqWmGDaZ4L5TAlvzkw+F6TrThHb9q5j2WzYRjd+z5SQWiDF9J18mMrQYzQpA5hINZ6/2tv0YQqk2rDsLTG0uq5a0jy+E8xPPCvQztHoBrJAATCwrnRK+dxsti33chkxHB+WXcrWc6JCyphIKc4KlrD5JXoAG3DqpNC0AB9sbbUXFOoiJ18qKQzcFM7dbK5TTmkQjOHEzDZqf1vvov3e+PTOzwsxnL6PGM4+otoq2UU1urooxqRBKQA6
 pdYfTcpg
 4sE7ei44lRul0hCvOjbALDmemfuEaHJrne7MtZ9uE2SMRfDBEW3mDUAiMI8PrYIYk5dhIMRsW0nYCAWSIB4DAIrsoSQVBWf6bc7kGqLxxwXLn01ccw73+GEHlA7ABuXlwLD4KJ4TJXHS52kg1xg8VgHHybEw5NKCWXDMHf+5KM9dwY1s/sUri0z1lAuIMh4YyPyTGpn9jTEKNK3RsKg9Kz6cpdLqsN06j5dZ2kX7+YMDNF9xNTvr6aHnMQ9zm5BjJ4R64BanWoPtkuBQn2dZ+SJveptFJbcWqSkdXfRp9XFoaVKtwEJ3LVk3fmazsZE+3l6K53lL2mmOeybKTAkeKWh2ZuSp87PoGzmz/md349gHefprpRuu3csK575YmR0W5MTqnybYN0AuB4FSpTMtQK1nTuKcnu7ivisqePTahxu1Su7S7UAFf+tXSfvemBvTyvVcQlgrLpQvq66UgcozyQvCchLj/mIWYM2qrDFKP9RcDGU9jWRZRLyqOuTlZw1uIXWPa2XvyCA0dlS5nRVa6bToXKadAm/cn5BgwyjR/rGrcApBK591vqYw1KUgnJG6OOfCsj3I3j+dxHmAJa8Ap8h274rnfWSSBKIaet3UU26PeAa97SG2faL6QoUn6O9LzECx3PbBN2IkBm/A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> secretmem folios are removed from the directmap. GUP refuses secretmem
> VMAs for that reason, but migrate_vma_setup() hands out secretmem folios
> to drivers.
> 
> Consequently, drivers that are not aware of this might access these
> folios through the directmap, resulting in a kernel page fault. For
> example, test_hmm copies the folio content using copy_highpage(), and
> nouveau and amdkfd use dma_map_page(), where swiotlb bounce buffering
> reads the folio through the directmap.
> 
> Note that migrate_vma_pages() refuses to migrate file folios to device
> memory, but only after the driver already copied the folio content.
> 
> Let's fix it by not collecting secretmem folios in migrate_vma_setup(),
> just like GUP refuses them.
> 
> This has low urgency, as it requires a driver to migrate secretmem to
> device memory.
> 
> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

tested with test_hmm.c and produced an Oops - enoent after the fix

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


