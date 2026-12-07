Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D658C606A691
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5vyPOF3
Received: by kanga.kvack.org (Postfix)
	id 95F3F6B05CE; Mon,  7 Dec 2026 16:42:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 935A16B05CF; Mon,  7 Dec 2026 16:42:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 825486B05D0; Mon,  7 Dec 2026 16:42:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 50CDB6B05CE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:42:42 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DC78CA8746
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:42:41 +0000 (UTC)
X-FDA: 85518511722.25.3A2317A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id F41F240009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:42:39 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W5vyPOF3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796679760;
	b=zf0XMm1i6ONSOv1unyT/ffP3IZXtTrsKdOIwGRQ3hJ90ymm/uo2X9R8oujPNNSXfc66MS6
	lmb7iKK/8uvgAyv4WGyp+b3dw9yY+JaxmPvGbDKEKi7ZjNEAELE6JuzS6d84+Tw7FwlVQL
	VX856Hoa7MR/0GY1p7U/RaUnFABoHbs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VjuNHtiSIb6Zl6vU212kF9UZCHpKj0NY7D55A5jUpCk=;
	b=b4WP9sCab+286IisS1rubMGmrydfpnihiv46cpnwE89Q82LewtiVaS9mSEj8ETvulkYYWv
	JaJZTeWpHSbASLwr1y4J0ecqco2//wcWShGHACDmGAtJw0cQUxh0xV93ZORSLBdtcqz8gh
	Xah3LoXr96uoHNxLdD+YjtBDseU/8PE=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W5vyPOF3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 616A16231A;
	Mon,  7 Dec 2026 21:42:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9281F0093B;
	Mon,  7 Dec 2026 21:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679759;
	bh=VjuNHtiSIb6Zl6vU212kF9UZCHpKj0NY7D55A5jUpCk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W5vyPOF3cYnpJKQoXz8J0wC+RmBd26NfFOgv8ulOWO4+69ESUS232cTI+ZDWAKMPo
	 OZn5bovNxA/OIdo6lxJsjndqOQPojCWQI4jSlFeK+9R89YQLRJZEjrgsE6VMrm4c19
	 FG7TJCVVDFJrkI9JFKosjdj0eg2ZcdvXRDvBpJ44uJ85CASX6lw1MnHo6GC+vmeRNM
	 d03MHQB8qML8JM1ErlIzoU2DDK5lF1kYtXL+lAW62HG5NFVZ16osf1J51TkYvnc/xW
	 oiHap37rTnKI/nuXRjdGJ1r2zZPZvXp31yH9hrd5UxoXRD9vq7UBZ3RJyTWAdRQ6M0
	 hAXfpst/92rpg==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 5E5BD198003A;
	Mon,  7 Dec 2026 16:42:20 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 16:42:33 -0500
X-ME-Sender: <xms:OygXax78f8-_3L02xXOIoP4VbSo1II3vqmOlou8eY2imz6bNZVEFOw>
    <xme:OygXa8UZVnnsLP6JvED8nhlLTUesJkR1D_Z6063R68kerLE78iRiI49ZPqFtxWvVK
    xPakq0AJyxmFRCXy_hEyt3BGBBu4WXTwD3kekVn76Ei04h6Q-4Kp6h1kg>
X-ME-Received: <xmr:OygXa3L_LQ3XECJCg2_hsSFMadBD98tulH4sENvHSmKiD99WovDncRIpAQw>
X-ME-Proxy-Cause: dmFkZTFFJuJ/xzq8ckK14PQCwlh+tEQ5LEJnc7M5xQyoxjZfsy0lQ3RYhCWLoaXSZup3Al
    +K54130tfAWkkRK9Hw9YCdanRW4k3D7ut6B+ap1glT0yrdvZNyeNrSRiBPqcOu1AHTX2xx
    8iNTXVPTRfBj3N8+QMj6u3ThjmhXdnt/g5vyXBgInHSxVi2H1eDLfvkBq1dDTaI2zeaQwE
    IO3DmQUXxMINd9E/x1pfg0j8tpBLS0MNxS7pYFRC2vp8iTIM8A9RZvHOIZHp8ybJNWHsWo
    KXt8HGRrKsvuFkgtfnJZRi1Rd2waBtMDl+wgc7QS4c7A91kNV9DlNUueGo5FZMIaeONuKx
    hI5gm/6iTemskVQElWQZoQcKXDuLmD+qVscJz+VlaziXEQ5Lnz0kvHJRzNuU2XB8++B3mj
    pQNjiAkykaOXWEHh/B9n9rMI6zFsWwhP+5YtMbqku8TMPiEyvPpQTvxlZB1Q372ty56SDM
    fvbJmPMFnmaasYRB1M2G8KjlDcySuF14HipfvY47oq/kG64Ve/BVB4Z7RyNS+bL0gkqN3G
    7LgNs4Zw4XGEfrU3oSjO4KVGDjQoYLeNwjrprGNde+4E5I/L7Qqtxgo7A7yKDyS39Lwh2W
    GOtQRPQ44VGhyrYXXd/skOlNi0orwnFYOz3OvW0VcMtH5N6q1phg/www5fmA
X-ME-Proxy: <xmx:OygXa1RY59uGvW2yaEpWqGjAAfcSVxVZosZGVlNjw3NjYMYO3RRhHQ>
    <xmx:OygXaxoeTq0TYRP70vdeAyZg3TLMXoDuUJ43izmIDUnu32D0v-_b9w>
    <xmx:OygXa5cPtVlRwA2Mo1Oxr6K6Z8XOTGGK8IaWMncClTnYXsaCkHBLrA>
    <xmx:OygXaxy7C_-ecqsctZMwxH-DF8p0ztrF7peRT9qDtzgMXj-_htDKeg>
    <xmx:OygXayp5jbDjTpCVx24hkPPQO1i7XLu01BfRV7gYkiH2XI8pTNuOEO_n>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 16:42:14 -0500 (EST)
Date: Mon, 7 Dec 2026 13:42:14 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Christian Brauner <brauner@kernel.org>
Subject: Re: [PATCH v2 06/31] mm/shmem: seal the size of SysV and shared anon
 files
Message-ID: <axcoJb8YlQQ6ysYQ@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-6-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-6-9aad65727632@kernel.org>
X-Stat-Signature: 37izm863hw6i58y6c5cgzxdzzhpqscc7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: F41F240009
X-HE-Tag: 1796679759-784128
X-HE-Meta: U2FsdGVkX186WG6Pf54OGccI1w4wYIbFSwI6EmmygfXb8z/xzY6KQczaBS92ELRqSq5VVhpIq/wSP4CMfTMOUH4KFaesNrkLl8FgyjN8dFX/R13dQ+Tz5T+0zHP9ekvV7ioMpEUzD4bkST//kUWBPSZr/ESwCWqX2DtZ8PWKpFQpjDK1D1gtzcU0SY8/rJpo4h7tFHlERDO7UBW6ezzzsn2XZC1GXUqvC2u+zksPxU9Y046FZ10ijlDHEEK5iA9SnPqMI7rTeYcL4K/Z/nU0Gd/Qety+C1H8lrkYpNNj5pkkXCaaTqRevhbAt3BgL/NYyHvqh6C+jHBAq2f5OMCAQEfl2NcCOL8o463ONL8zBfWsxX/GkQWlx1O4QoQQU1GYcTIGylC1qcojuBPvktrSmvNcLvkyFx0jwqgqDe0yPnqEYWbk5pieuULco3xrEbUyVQFP7kSnpgw8A0sJPLNmHkl4hhyko4IvKN1s+JFrihjZMcd3R28Te+8sADfPK7VuNswbhNJa8BbEvx50eHY6pSjsm+imKMcGBwax7kNAFruccnRSueOI2UOTNViZYkwHAkkjzeHv5CfUJwA1JNR7bAlNzWhym6Qt1ltRuWMHcKNcYXma4OJsPGw2mvkHUhpcZFslfUpWfs5PPXTg50SJXyfbh53ohg5pvEOve0u9eqksqsuJMqof6EQ70Kk/pmToQLH1wy8jo8djJKsYxOhnhG4nGb0CLWnjwrp+nopTDGp/oH5t+HIPfRP/GV2W9wb4r2/y4CvYee0tegoGSMu5/uQ5iAay2v0JnJaGIW0oL+iqm5phtBXlEE731NPDSTpaee2SfG9rBjEtPyNCDgPU967w2pq13NCdX9IPPbeJKMb1Vkd9jUAFbITTxbMlKTRvMtvPz4S6QgcWZX5AgyuaNLRg52AT0Wm8HKF6myKTdIw/jJs0oKM7nQ+401r2h94KRhu4/cv9Naxiq4cWjm8
 yBbUaRPE
 Fu7pX2d8YN3K4VuNTZF7+gu2H2jjkP2T2bKl0Kjoltvd8ash52CKyrHSCiIqrQe3z4moB9rn7JWpv2OPTG8Uo24qL42UawJ4bpM5iitPauyhNSe2nioaEor8aLeAk3m0fH+okwNtEFWC2kGwTCGVssY5zSe0E/9gDfoNsvV0kpUMctR4BMjIBv57fwhALgQQAfMmmYaicQdHPSc+xjCyD9o6vh73lYr4GwQgcWXjSMcdB98UWHd1Gf51anCOM/ACfEnmCNotLK8GxEWiIXa9AWW+PwJElRFUgCKwS548uxEszm3VNUfz0/xkVk9OEBGVvWAYA5V0PrEVEvzCfoe8pqAGLEQ9U92Q4okyUoF8aLlkFx+p9URI5Yn1o4wT/VEpfXwcO6h8GH5LJOyftnwRJdp7R3dB2aMukEh87ZwxKSdaK2d6hw7dazlwNLAE0LdgM/ICWedUtiabNtcBYOYSSJzCloI9zVOwxQhzfK6rdrT4SHEjI5/T2+bCe5tbFGcwLTHiNGS+EbFKgIWpCwoizXXuPzC85WHIM13nvET4o4FOYFN1NHAY0mArbK4Sr120PeFglRtHVx643GrE8TBJNl8gh4FM4MoGZPwEAffdYn/zz7wDn7oXlRF3bAUApumY7xqshrVIo0QtpX66qOlcS5i5OI9vhDHIKtR2C
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:49:57PM +0100, David Hildenbrand (Arm) wrote:
> A process can resize the underlying shmem file of a SysV shm segment or of
> a shared anonymous mapping through /proc/<pid>/map_files.
> 
> We account these files by their size when creating them and unaccount
> them by their size when destroying them, so resizing them can underflow
> vm_committed_as and the RLIMIT_MEMLOCK count of SHM_LOCK, and add pages
> that are charged to neither.
> 
> Consequently, an underflowed vm_committed_as lets the whole system commit
> memory beyond the limit of vm.overcommit_memory=2, and the RLIMIT_MEMLOCK
> underflow triggers a WARN_ON_ONCE().
> 
> Since commit 77142517990f ("shmem: update memory reservation on truncate")
> we adjust the commit charge on truncation, but not when writing or
> fallocating beyond EOF, and we never adjust the RLIMIT_MEMLOCK count.
> 
> Let's fix it by sealing these files against growing and shrinking when
> creating them instead, similar to what is being done for SysV segments on
> hugetlbfs [1].
> 
> Truncating such files and writing or fallocating to them beyond EOF will
> now fail with EPERM, and F_GET_SEALS will now report these two seals.
> As udmabuf requires F_SEAL_SHRINK, it will now accept these files, which
> shouldn't matter, as obtaining an fd for them requires
> CAP_CHECKPOINT_RESTORE.
> 
> It's highly unlikely that any user would rely on this: e.g., CRIU only
> maps and reads these files through /proc/<pid>/map_files, and only
> resizes memfds. A search didn't reveal any other relevant cases.
> 
> This has low urgency, as it requires CAP_CHECKPOINT_RESTORE.
> 
> [1] https://lore.kernel.org/all/20261125-hugetlb_fixes_2-v1-17-db27fd2f71a8@kernel.org/
> 
> Fixes: 640708a2cff7 ("procfs: introduce the /proc/<pid>/map_files/ directory")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Acked-by: Christian Brauner <brauner@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

