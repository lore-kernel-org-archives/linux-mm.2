Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAC0F606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 02:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=h2b+xxVX
Received: by kanga.kvack.org (Postfix)
	id 67ABB6B05B0; Sun, 20 Dec 2026 21:48:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62B536B05B1; Sun, 20 Dec 2026 21:48:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 543496B05B2; Sun, 20 Dec 2026 21:48:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 108D26B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:48:19 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 47E2E1413C0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:48:18 +0000 (UTC)
X-FDA: 85566456276.10.BA289BE
Received: from mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	by imf14.hostedemail.com (Postfix) with ESMTP id BA9B6100004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:48:14 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=h2b+xxVX;
	spf=pass (imf14.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.51 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797821295;
	b=KWATWmkqlIKVoITYYX4S7YbvXq9/LQbKTKCEd64wb2wh4TGVsbBo9VXtDkewIDNW+45QSQ
	YQSrwtj2E+LoFJEnWTQACnc93Xfj/ewkeikrTb4E0o8c2+xg+zWmtVidR1LSQTjuJ9hqmH
	1rBaAUuzR0BkYB8mM88FiTJSqLIz/xk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797821295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9jpsy92i9IoFAzg4I1AXk8y+8fc6eWghof6xnvJBIjw=;
	b=b2EdsqhS1NmfcwY1OPvvJYm3umyUYnBCFsiZtGoF6hY3xPmlhSN55xy92okR5snuGhv/bT
	RBGJD2h9nLj9qQkFJkizTfLptmzwnw1+0xoNAyvCICTcJiiEhodgE+CAyiTYX2/DBfOkp7
	UqFul1EASlygHY5FkDONjS6QjoPbB5A=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=h2b+xxVX;
	spf=pass (imf14.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.51 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=R0AxGF7yxm1pzuYKjIj4F/doIBtBJsT8id4QnMMJtgk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797821283; v=1; x=1798426083;
 b=h2b+xxVX+HWrQG9XrJM1PXXySNmwaEAXQiRYDqlrjkkgT9mcg6B0kPUIr4TjDsdcr4UnAb4C
 FDkGmiKwhyExev1pPw9VbxLwau2owowTyv33bR2BJwpTzhkLSmxYfS8X8F1ufrNJvX3emQCzqAy
 UcfZVkRfcSRAKMKjiCg2otPg=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 615ba0d21e4f99f5;
	Mon, 21 Dec 2026 02:48:02 +0000
X-Mizu-Trace-ID: 615ba0d21e4f99f5
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 10:47:54 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Gavin Shan <gshan@redhat.com>, Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, david@kernel.org, liam@infradead.org,
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
	akpm@linux-foundation.org, kasong@tencent.com, qi.zheng@linux.dev,
	shakeel.butt@linux.dev, axelrasmussen@google.com,
	yuanchu@google.com, weixugc@google.com,
	baolin.wang@linux.alibaba.com, peterx@redhat.com,
	fdeutsch@redhat.com, shan.gavin@gmail.com
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
Message-ID: <ayiTWkhHDy7Q2mpn@MiWiFi-R3L-srv>
References: <20261221010121.157247-1-gshan@redhat.com>
 <CAGsJ_4xgOPOL1YgCoLCHaNDydpchGx2J40fCz+aFw8_RCsXMkA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4xgOPOL1YgCoLCHaNDydpchGx2J40fCz+aFw8_RCsXMkA@mail.gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BA9B6100004
X-Rspam-User:
X-Stat-Signature: c447iu4psrsga41fz5mqiqaepo7grd5p
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797821294-478127
X-HE-Meta: U2FsdGVkX189QbFHrAxuu1p2ZQfXknu0pF9CLv+rbvObCYnJCfjTVt4b8pUF1Krn1B3pQDRdhZLIe2zVQfrF5wxOe8l6GM/92qLTF2juOhLfAYfVev7qARyQZytUnao5V3AfWvQD4IoTy5hQ97a8uUug+ZZ5Wetu0LSgSzsetGIwNdgwdiGYHoMso3e7kHpQahq8Xha0VOM6jFAPX4fEILgmM+9z2EUpuJY4Kk49Sh02jgIgZAo4mW3WNKYhReeG0dw6wmLycMRNnOyf6dOWvM42PSFPAky5fSRGNF22nCTVSZXFV8FPYFd32b4QM5U0j7kC8jESKeL3jHJfFwGVg7U49DyTc+jajBcoj91uGSZPJ4f08oxU0g/FotCZH+E1Ay8rmtURHz4uUZq8FjrIqZ75H5zMF/eLCe738xolPBzovD3AXsX9JUroHT6hZc1KonjMA7C7AFgTDnxi5DldDKakpEqiMbtdOsKEqk+r1hZlCD7Rx5OinHS4vJcR5MngSj2RDaXe1Mi4Fyr86s7b/PUitw+f7fEo9XOSPQaQYtckCB+A/0uGoAkifhOXZLULkgpLYQL2VJnsQmBuPVvdvkL8/E1QrGwrZ8wPutYVzv/qJmTaFhRUSJM3DRRuGF68eQoiDk+pmI3p0rBQIaPs8UjLVP+iaFhLrUWusawG+WUoiK4EPX1Bm67XYHh20ul5wcJHUgXOf7fJKZ4yAbCM5lAu78IwCs6pSUhA0JfESupeR0E5PaMlHzqCWAShHSp0MM96MGCpacnz2Hh60BWSTQ0JCDI73jFfjAaSZGId1Ah2bdHVupE2VKerlpOX8W1VC966hTEyi1IYXUS+bdp0o3hut8gIB2HNuXm2Yu6ExkPN09ry/xCvYIm+YGSvIn7Yu/juiSOCMjBAzw1idzfrU/O5/ST+vraxb3SiBNrhWPgLwIE/H88sXLMhLpumN7U7WMVuIVdUiOk7K4SPXJT
 NhMjKg4J
 7JMDVbQ2yD3qQPoFbl7vTXb9RoHD8nHS6QoDjmDkxJQFrJnOT9Me7WccBP2lfpxv4RcxMcTKJF0LQUleAcsSix2shTnyzBb3TU/Tqhw6Dsr3a7aHRpD78nd2P1tjIuylPdFnaZSH0gubJ0cOBR6DPPiA7ZI0ZVK4FjplEVGDw2Q3kE2SzWp6RNosXoddwY2BtbOcNZKphrMhSlkXobsOp3aCtcaSLypgkXMdCew7wd2nij9M+GkVNcTLA/gAMT72rvyuont77y3IlLWn0MfpV7pw80nHB40+mZIsG4Fp6vUG/eH+olO0PMeb+E6R5+cH6QGWoyZb+PQ9WHvtVWwv3FWTUlncHAt3Njn0f4+clcIBmYM70G8x1q96uYflNKpc+21+5CekIJX+J0WYO5X9rf/BuOyH1NGWrvgUpUhralOsZeK2otF/wXDqfKHHzuFSgykfpuzlrK/D0B5MJWAOZNnZsvtwnK5lBO0SX01Qx2jp6iiY3rDBUSZdMp/nmY2GUQ/9fsp9vZw6S2xJK63QIRzU3mGTFY6ENaGCTjj5vUo6qkgXdC77g9dvHMbjre9BWkkgXI7rC1/W7S42/Eh549R7Pcx5Z5NZc0fZlediMq2kJ7pnXLo/4aWbPi+s4aTOlJdqFr42po9nIQSv+RITh6fX4138oLYGYcLXLv0K60y5n6AQqtP9Dc3ZdZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 at 09:22am, Barry Song wrote:
> On Mon, Dec 21, 2026 at 9:01 AM Gavin Shan <gshan@redhat.com> wrote:
> >
> > There is performance regression between linux v7.1-rc7 and v7.2-rc1 on the
> > workload, which compiles upstream linux kernel (v7.4-rc7) using 70 parallel
> > threads on NVidia's grace-hopper (arm64) machine. The workload is put into
> > a memory group whose memory capacity is limited to 4GB by 'memory.max'. The
> > commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
> > folio_set_active") is identified by the git-bisect. The 'time.sys' bumps from
> > 17m42s to 43m20s due to this commit, as the following statistics show.
> >
> > grace-hopper          prev(6cbdd9726fb5)  post(6cbdd9726fb5)
> > ============================================================
> > time.real                  1m42s           1m54s
> > time.user                 20m15s          20m23s
> > time.sys                  17m42s          43m20s
> > pgfault                   88,639163       86,123877
> > pgmajfault                14,122409       13,282367
> > pgscan                    79,976508       88,642151
> > pgactivate                19,406347       59,429531
> > pgdeactivate                   1973               0
> > pgrefill                  20,281314       73,771169
> > pgsteal                   39,485398       37,409181
> > pswpin                    16,405654       15,037986
> > pswpout                   27,364492       25,034661
> > workingset_refault_anon   16,684391       15,284005
> > workingset_refault_file    1,575057        1,789412
> > workingset_activate_anon   3,703734        1,172488
> > workingset_activate_file     375772           38907
> > workingset_restore_anon      802809        1,172488
> > workingset_restore_file      197765          360263
> > workingset_nodereclaim         7097           30323
> >
> > The above statistics are matching with the changes introduced by the commit
> > 6cbdd9726fb5 where all the prefaulted folios are tagged with PG_referenced
> > by folio_mark_accessed() in folio_add_lru(). This causes a true returned
> > from folio_check_references() in the reclaim path and it avoids them from
> > being reclaimed. Besides, the PG_workingset and PG_referenced has been
> > wrongly treated as being equal by the commit in lru_gen_folio_seq(). They
> > shouldn't be equal as extra accesses or references are needed to promote
> > PG_referenced to PG_workingset as we're doing in lru_gen_inc_refs() or
> > lru_gen_set_refs(). It means PG_workingset has much stronger syntax than
> > PG_referenced in the MGLRU design.
> >
> > Fix it by putting the prefaulted folio to the most inactive so that they
> > become eligible for reclaim from the beginning, unless they are really
> > active (hot) and promoted due to it. With this patch applied on top of
> > v7.4-rc7, the 'time.sys' drops from 31m09s to 15m26s on grace-hopper
> > (arm64) machine. No significant improvement of 'time.sys' on x86_64
> > machine from the similar workload (compiling x86_64 upstream kernel with
> > 60 parallel threads with 4GB memory limit) is observed.
> >
> >                           |---    x86_64     ---|  |--  grace-hopper   --|
> >                           v7.4-rc7   w/ the patch  v7.4-rc7   w/ the patch
> > ==========================================================================
> > time.real                  2m15s      2m17s         1m44s       1m30s
> > time.user                 46m29s     46m12s        20m43s      19m56s
> > time.sys                   5m39s      5m20s        31m09s      15m26s
> > pgfault                   69,862879  69,962103     86,337818   85,336517
> > pgmajfault                   879259   1,028847     13,219104   13,114315
> > pgscan                    12,269202  11,241585     86,592992   65,297162
> > pgactivate                 7,417443   2,684173     52,727864   18,494109
> > pgdeactivate                      0          0             0           0
> > pgrefill                  12,162582     560835     38,834787    8,387390
> > pgsteal                    5,890211   6,059571     37,967408   32,216680
> > pswpin                     1,099748   1,270668     15,062860   14,756183
> > pswpout                    3,366730   3,557115     24,863093   19,671482
> > workingset_refault_anon      761392     887002     15,306522   14,944730
> > workingset_refault_file      911354     910008      2,943197    2,004202
> > workingset_activate_anon     149325       7698      1,039350      324700
> > workingset_activate_file       9640      12457         46911       25996
> > workingset_restore_anon      149325       7698      1,039350      324700
> > workingset_restore_file       34005      46964        296825      180914
> > workingset_nodereclaim         3712       2176             0           0
> >
> > Fixes: 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace folio_set_active")
> > Cc: stable@vger.kernel.org  # v7.2+
> > Signed-off-by: Gavin Shan <gshan@redhat.com>
> > ---
> > Hesitated to post it for review since the deliberate tagging the prefaulted
> > folios with PG_referenced is dropped by Kairui's (v9) MGLRU-FG series, which
> > is being merged to v7.5.rc1.
> 
> 
> Yep, that would be the case for 7.5-rc1. However, for older kernels,
> I think we still need your patch.
> 
> I made a couple of similar attempts [1][2], but your approach seems
> better to me.
> 
> [1] https://lore.kernel.org/all/20261016213115.70515-1-baohua@kernel.org/
> [2] https://lore.kernel.org/all/CAGsJ_4zY5PrYgbFvY96R+52Tftp_eVrMkSbf_-2b3Tw0r6FgBw@mail.gmail.com/


As sashiko pointed out, do we need change back the code in this place?
Otherwise, it may cause different semantics in different paths, e.g in
folio_update_gen(), promote to max gen when 2nd access, while
lru_gen_set_refs() need promote in the 3rd access.

@@ -850,7 +850,11 @@ static bool lru_gen_set_refs(struct folio *folio)
                return false;
        }
 
-       set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, BIT(PG_workingset));
+       /* Promote on second access */
+       if (folio_lru_refs(folio) > 1)
+               set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, BIT(PG_workingset));
+       else
+               folio_mark_accessed(folio);

Thanks
Baoquan

