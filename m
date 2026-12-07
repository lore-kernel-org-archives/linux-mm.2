Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C493606A334
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/bBXb7D
Received: by kanga.kvack.org (Postfix)
	id 6C3BE6B05B1; Mon,  7 Dec 2026 18:45:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6995B6B05BA; Mon,  7 Dec 2026 18:45:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 561A46B05BB; Mon,  7 Dec 2026 18:45:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 27A9F6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:45:55 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 94CB614087B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:45:53 +0000 (UTC)
X-FDA: 85518822186.08.24DDE83
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id A837180011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:45:51 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="E/bBXb7D";
	spf=pass (imf30.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796687151;
	b=JN9qWRx5im11In7FlVPWh/S/qWfrMt1RQEKcN/eEgjwpjkge2aAmoMUG2ivYQ7Do4KDJon
	SGaHG1HGwZQ9y0lKQkykka70BhnUmcapJ9zT6yEwhvuZVUtX1b0pOh84q15kVoSmGkfbdU
	eg3eIKukO1VMhf51sVCF1XQWWvjuAa0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796687151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nqYwu/Zi9W6O2yZeZS1XvlFbynRW7KbiRDK2VnSIhm8=;
	b=LNWkRmyix87e8M1DLMArI379lc41naF3a9eyAnznVrh0pUh9+9L+bCnR78539ZtUJkOdGX
	HSHcHDQmH29EZgHy1r+Vp3hK4iquwmQwsjlg2CmnMqDe0LRkddHAlvbmzFDiLCzkITnWU5
	7PHj8PFiUPwgAQiQxhEfkT5H+NJzFzw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="E/bBXb7D";
	spf=pass (imf30.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2099C613F2;
	Mon,  7 Dec 2026 23:45:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C46F1F0093B;
	Mon,  7 Dec 2026 23:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687150;
	bh=nqYwu/Zi9W6O2yZeZS1XvlFbynRW7KbiRDK2VnSIhm8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E/bBXb7D+7lx1JnGxJDKo3fTVox38ui7HosHGAfVst67MbOULYXsuTGo5/h1ZrQ8A
	 rMbVBrYI6MLfNi70SxWS4W8MTaez7xXotFzlnAxBgYcjUOFj+6akTB08vScxVKNBrk
	 jJt5bTpdZpO65oN3dspq41ScyloT918htspXr2v/qCI7+jWNBZ6qW/ie+0iM58fjfP
	 F4PA6e2khnK2NBou41D7nceZNfA6+gZI6IRujwUbUx3scQOdGbd8X3KrFELnLoDG2+
	 0cGtTREvOHj9ZCEUswIT1GmoxAe65o56YN/CNHo6H2d3qCJKOuGrrIBXJ0gRaVQlCh
	 dIh7oM3g5knzQ==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id 51E3E198004A;
	Mon,  7 Dec 2026 18:45:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 18:45:44 -0500
X-ME-Sender: <xms:G0UXa2qRhqrIcFsQC7n-V_92LLWbpkGgU6FrfGzQeuQ99lB20kSFOg>
    <xme:G0UXa1fCDmmyfTTYgh4wWN-Ws9Y41D2rm-qmlCZRCS05e3yL66iBnd-tZUDW1jMpp
    s3ms7rWn6RhxpqFvsuUSdEPAK6L594jNv5Md_4Rxfkez94EL6n2Kl02>
X-ME-Received: <xmr:G0UXa-Snw2npesQd35Hw2ZU-OjkP7mrPBywisC349qfh9B_CaWEVs1fk3EU>
X-ME-Proxy-Cause: dmFkZTGU9KSYWmPyINFg7Ti6gnhLs4soMFQu4hdrgmaMTkDPaVntmh1cKUwdUJ5nsv8U1x
    /KNBSn8kwqVtiHgxHrCnCw1qgWJo4PavaCWHchxQ/kCGxdXGcQ/gM18Jn7xRkiaLC2kYLD
    jHyromsU5qPJ6XrLD8/LSEjycVPdQgERE1d42iHGSDGpCTmmtt7iuljEUMKO5PgBicE010
    MJh8rj3eB5ujzt2A3ER8t5v2vD97jgYdHDZ5sb7dJLRhrl8O35WxzlWOee6h41L5fDkt4m
    28+H12TH4IxTO9ycVigfwCOSu8DC7EkfZRXQoyWBXKTaf54NBB8OvDO1H3nwKGRNPwpeEA
    1bD7Glz0TTd+NDnC/i15ycLJ6UEBR0Tk6dGTaTpBqQdWS5UZj4sHTHnh6YJ+uHpfIIxT0k
    WfVMEUIhAEPpb1PPFTbnEkcZ1KZg7NC0raqnMycWu6VBoQ/KgYZ+Up+9C+ICVgbdEZWpar
    stct0u09Lebbdk8EYzlWx5xuSyq1AVxfDXwsQvYp+rJ9kYPxeavZAqj5xJIdp15zATAu3c
    ZFHmL9pd3Rm/oA/iX88rc+acVJb1b3pGMypkGV1RHBgWRzE6kLXyE5OhvpmWwotjJ8p0hI
    3BUhLkA/NY+wzOqBLVzlB0Oj9PzHB8yq+5e/nvsWjotfxjlaMw15q+8Dtb5Q
X-ME-Proxy: <xmx:G0UXa_DBj_QfswhforuhjmB_7KmrYBpGMjTSU-aZlBf8VfnvCDWSbw>
    <xmx:G0UXa2jzT0yLf-x9NXH9EtOCUthuUhhmVSHcYC8A21G4ldQ8ErIomA>
    <xmx:G0UXa0Pm4hBRMlknyhSBHkqBAFYtAHMzhs6dW71trfEOgXe5RS8z-g>
    <xmx:G0UXazgdhufl95O7JkPG6ptC7NdzmjpvqZjVgCAqcMJSNB_fzonNMw>
    <xmx:G0UXa6XQuVxTIyaK656q_S0QHAIA8rpm9i1AytXWEr6AIZGv5g9L5AJc>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:45:28 -0500 (EST)
Date: Mon, 7 Dec 2026 15:45:27 -0800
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 13/31] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
Message-ID: <axdE-nyKDqWr2ASo@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-13-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-13-9aad65727632@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A837180011
X-Stat-Signature: 43jpznmm7rqgih81fdqqooxaxacdo616
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796687151-804549
X-HE-Meta: U2FsdGVkX1/V8eZ6/i3oJfvbQT86PkLk3jJ3cL2GQB6z1AzqDp6g+QfpvgnuBJnEtPDzcuxE3HhUwBR1oVbgkDJCnrV1D2W2SonRTRshY+aojRwmN9wwRPvyadDbVxl/jFYAboFCbK5sqRRZJT5/LbICl96h7ctglBCg/EYvbD66kW9Yrg1wlDyVtkrqWMUnaMU46le7i7gksBxVAyr2pVMbJICCdI9Xh4kfZC+hf/DSU2oQubhbEgnDkY2y/zp/vtu0Vp9QuC4q/zj6Ci1G4UV+I2NedZLZgbWiuHYDju78tAwy1SAij118g8h82ZbQRSoXlP23iKs6AGczSpOyu8WebbkSKT7hFY0+RQfbkAkjiG/GHb9VJmuAcK0Os2+GrNcwbkWPzz6mm5O+pc9yLypilB7ny/3m/PkOKFXPwdehZTqFcdHhVm79MeHbnFjqkvdh7Avi4CsBzduLufnSQid5/kyjbSgWqMaw14N2me0CZPci7zOmzpN2LtUGcvAhgMDYBkqeAtMfkqORqkp6ptXu7tnRxIrq/jkUBZ8YmAnpa0DRDf8D75goigsOq4I0rBBxD2Z/V1iH+X41uBHkrhNG6BRSp4hF8gEZBBr6EOHGWD5xGbWI9eFMvnyqCACCMCeLKiB1Veiat1hQZWFr8MyPRFf8XjftjivlkWFGzMr/X2HlkkCLeGr0nXt3Ar4ll/5uQ38RWcaoSd2iCYetfFJU6WRAsxUnQhOdhcebdTugqNpraDwgfvj0W8xmVPCngDyAxAdXZDiND2QzXzckmCNFS1XGd66njxbJpXx19vMvRjnADVyhPBQ1EosCV6ZalSC/K7kTi2Zxzd6xqV9VPBq3gjfWXuhQe4ZjD7RzPTeXaHl/XZQS+NK7f9z0ECMIIgclH3AY07Lp3mLOb6vLTboopC64O2JvFSH2q8aiYdh3NdIrEfr2yj9Gi3etgjZg1CMATfHjfD1EdGUQ37O
 le/xDuMD
 Nr9CTlXoRjLe6iA2RE3jYxkyINE4xFd5p9cVUJ8anlezFrzWImmj9k1dMbnrdMJPyX5oN8HcBy4d5ZPwPf/bhb+4Ywl3cye+MaxB9xO68DFN5OPSeVkpHXUdm/vDcZlSrJqlQT56Dp2B4WwT9NDMZ/BU7V8Ktl/hpks9WvPyl+H0dqM8orTVunh+Dyt5yO/botbR2AkgC3b6QaujF+MB55Y0Pp2tRK7GAkyJcDQpfhQF4uQjNFi8oQ46RVlWw5WhXJgy7G/p8NqMy1yLCzgWo5T8WtlEJ8/3JSd7rkZcpELKRc/ZAVw4bgrNE6SvUTTHW/wxJqWzUg4NchzfS6JMD8bQdwfaJEoEjtfrGN9vCYWlNK796kPJf1PSFhLmT86mMEaoc0eyGklNAdEvcRvcKgOu7aiTo3CbG1lYBJr6mVh7B3WkgOeUE6Yh1B3lU8GuBP+m0BFDoGTSgV6I233cL2WfaS83hHwXWmanr21g3yW/kdN40/+STC8+c+S82Mzp/ziBQy2DBvLWDWs2+qymkM8R1JJ6vugVwNdnGkryR0atbqP2NySjsFe8QfsGZbJzVLuKFc+kPXzPEddoF/omRRND3ePXcJDKTarVGzJWUPDLbSd52eKRcdTXtb4YCO2oD1u/xFefUoE3z2Sy7AN5/cfbj49rOMAsa8vgdOy9V1Fm7forJG9AKEGYWkxr/oz55xy1r/ggcp3sEycoXkjlWzN89ZSuDAPOI+Kg4cn2H3Kd7//eoEgYrWyiec177Z4BfKAEp9WBwSYyjVWY4x4x15TgGL3a5llB9g09FjkZttT+QWAYMlNdozXcnhlqjsz6X+6QX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:50:04PM +0100, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Acked-by: Zi Yan <ziy@nvidia.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

