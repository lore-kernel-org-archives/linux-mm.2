Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 340B4606A33A
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BttLR3//
Received: by kanga.kvack.org (Postfix)
	id 46A8F6B05B8; Thu, 17 Dec 2026 13:14:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41A966B05BF; Thu, 17 Dec 2026 13:14:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30A416B05C0; Thu, 17 Dec 2026 13:14:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C518C6B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:14:29 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 50A2C1A03E1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:14:29 +0000 (UTC)
X-FDA: 85554275058.20.B08A9DD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8E09A1C0016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:14:26 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BttLR3//";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797531266;
	b=JvWOMwlZPOKV8aNQbaTrrJY4hAPNVNdVUlKvobWs4TCcccSn+Ky+Y4IpkSdTbo8VXgDfeU
	jN5UK0kc89LNzKzoPXf3fGYYy4V8OSObY+bxSnw+e89L7eayxXURocOKofE6LCxSUS0QqQ
	GnxKrBHkvCmI1YvDyypDfacFNoE68vs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797531266;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=XT7M2sYIvxw981yUy+ZHlC1s87bSHPyhp/r3a2JfZLA=;
	b=eEJMKO6knlj6jqGMu0pkA4TOcC3lgyo9R7gS6od4D/gUC/t7hwaBH+AbKXgBy9kjPtPwXE
	ciZdMh9EEWS97McuQ1kdoOhHfjYO2FQZKokgQIu2ZkIw0UpamQ7Byo8f7+x0ZgpDmXS3lu
	/Ti2ddMkOyT4iU+Tf1dE04e5QeZyoFA=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BttLR3//";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 00D6561352;
	Thu, 17 Dec 2026 18:14:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF1B1F000DB;
	Thu, 17 Dec 2026 18:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531265;
	bh=XT7M2sYIvxw981yUy+ZHlC1s87bSHPyhp/r3a2JfZLA=;
	h=From:Subject:Date:To:Cc;
	b=BttLR3//rNeE6gSjqWotdbsPptGVNKjMSh1lo2UybX6oZUs601Gtv5x06E/012wlW
	 /Utk3PqAtyxv78i/ejRoEDvxiGuIirWalbuKLlqIvq7DjfB0u0qjmAbBxPHoVJ0ItH
	 ggs0xBE3UTKbOA+ichsqz32qF1GMI5piCLghLFufSHyPWwoZn0N0ZggpboJHi+uDLK
	 E5m/Xda5L1OhFA3G0Wp24Aq9TM6X80OkVGaXGO82HQ+yitXpFB1yfYqva69opaXSZA
	 19A873isCZBFRfPBmx38wwlNZBOFvvYfyCNkJpWjF0HOpq3twkqyY8x/bCx3E/5nvJ
	 o680B2eBv8AYQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH v2 0/4] mm: various sashiko bug report fixes
Date: Thu, 17 Dec 2026 18:14:13 +0000
Message-Id: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NPQ6DMAxA4atEnnFFQvlJJu5RMVBwwKIiKC6IC
 nH3qhyg6xu+d4BQZBJw6oBIGwuHGZwyiYJubOeBkHtwCkxqCm10jtLKyFPA5zqg531dBDNfFpZ
 snlf3DhIFSyTP+4U+mkTByPIO8XM9Nv2rf7lNY4qVLTNPlbFZX9QTxZletxAHaM7z/ALWKD4Xt
 QAAAA==
X-Change-ID: 20261215-sashiko-bug-fixups-3f769e95584c
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1487; i=ljs@kernel.org;
 h=from:subject:message-id; bh=KroGmKr0B8K+SwAU3w2N5/HTJqMIAKSkczKizZOBhbE=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLJV1Covlnx4ZLK6LsJ0td6CnUsSvmj8alfOuZaumbvcL
 49jdbdjRykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACbyWprhryDf6o2KnSYmc76u
 nXlGzjmSdZ5H+NS2pNVP95+R64tSymX4X96WqtORX3prwvNSVafFn1qCd/5dIj9v/orGNLEs8b8
 HOAE=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8E09A1C0016
X-Stat-Signature: itdmnzc5enojrjqpp96mwp4dfxk35qcw
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797531266-769140
X-HE-Meta: U2FsdGVkX18ydxNMUauNEf41gM56O/xmQDqCTy4r5ato7prWvTcUPG4VIJl6GaTxvWYAwqMZH5D4blZ87cj6pq8xHD/8LdTU+S6XTfuLurmBjzsAsYgPnW/vxN5GtQ8s/oG3ooLJMOcGeLKNEmBgmiVUb3z08KMinVdFUaaM5IXaDhvDfNv0t1d3m4PVUOoO7CbrqMMZdkJBTdSvHTiGYdwzRtbbft5w4VHOatKIUmdGOEJCg6x4QXEtq0P2x3IydebLh627rN/f0HRy7Jv2yYvQgcwb5IZ8oetf/W1wp4m0KPlzEEJyBIkL57plqXwlWET7CwEdFFscTrB82zngFRsmP/wjxAjZ5cwHoRjf4zkBnlPLS2aeMHgPxz8uZ295sQOge7pi0pNDNFNN3XhClmlZCAfFq25Z4v7mnsYDqMYbTWbvMlu6zwzHGjS//OhsHTNQ4izgFJhXUulvVIih9EF5bZec/iJ7tzmiVgzasMv1JHhnmjPfet7aBrOHEVxK3ewB6Wcmdk5IcJdsg4ylrOk0BqCUcIqql7rtesoIlZc9WmLRCeTcdeP8LgSycIa/barJijWdNqDsV/ZpH7zKUP2nW3Z0AlbsHBDJn8He2is7BtGk1stAUdIzBD6dklQAmj3ETVdZFfY5uzJCmnuKgWnEnXW8WHww1AIokTHPQDFJFz/XZ5O+gz/T20T3ikijQf8fLeYG7xmKMouxPrdnmpzkMjNrAwGKCDdWS+RWQ5ZAaOKn8v4BYo/mv1pLYqYINrkf6jisRjB9ApaXGwc/p9VyHPVnJqitiQ5q62gAPf/0GArHTyobZ5G+MTYvx+CakiWNGyQHpOSqj5Gj9N4XbGOEqLEXxxB+SIip4uBG5bbuNdE8c2ll9O/nYWI8TT0/JvlRetGxeDSvDsD2eWp5jKUwjUflRVqLymJJ5TPYOENtCs8jTXz0NBN4sMGrkhWtI6Izm1IqXitsOsT4yTx
 DD+OROpn
 k0Xl7Fe7qRyaNfacrNNb6qzlCsyjsbT5cbgGqg7D43Hj+Zf9meM8YbhLSbID6BA/TJ5jqvWjcx4RFGV2HsU1IqS+x691TJGaPdl4RNpJvTgXlIR8cVwTDlRv3W4o2BegiMz6DWEzHBD36AEVUgRJrg+bpwn5oIDJUeBRy9zqwCXPb+fGCZdzWaGyjyat9lQS99kOhWLuNFJn5ll2WRqs/uO/yHk7JakTCcPQJEa+u9Bq63owV7vOb5r2IuNxhCRzGqZJzIbdwoY6FdK+2R8U6coeXuK/zpI4rH2hpVZqNYVcB1qe/V4M94/fHj+ro4+ggJcXIRRcmijPv7Jxd8ql9MV+e46dRdY8Eg/T+42q7xmw8AnwQ1RRmq/11Vq31sx+n3dV88bBRRMkBGemO30dw3vZQI3teDlAXtG57MtnOXPXEvT2eTBfwo1c2FeKZnQpm4ulcrccY9eEI+845QYxBDsobhDiIXt/A0WFypY+kdCgrZAHjQ5qdyqomkafnjw0OKJ40ZBlghp6QrlHajZWFFDJW78j1eY2jqTrGEhHbQEtBnPc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A miscellaneous set of sashiko bug report fixes, various edge case stuff,
probably the most interesting one is that I seem to have accidentally
broken nommu with the mmap_prepare work and seemingly nobody noticed
again :)

But that is fixed here.

That one is probably the only one worth sending out sooner rather than
later.

But since the merge window is literally around the corner, maybe
easier to just take all together then?

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
v2:
* Propagated tags, thanks Gregory!
* Updated 3/4 to use a stop field in struct pagemap_scan_private rather
  than checking for lack of walk progress, avoiding a redundant second
  walk, as per Sashiko and Gregory.

v1:
https://lore.kernel.org/r/20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org

---
Lorenzo Stoakes (ARM) (4):
      mm: support PFN remap mmap actions on nommu
      mm/mprotect: do not add error to page count on page table alloc failure
      fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial hugetlb page
      fs/proc/task_mmu: do not read young/dirty bits of non-present PMDs

 fs/proc/task_mmu.c | 14 +++++++++-----
 mm/mprotect.c      | 25 +++++++++++++++++++------
 mm/util.c          | 13 +++++++++++--
 3 files changed, 39 insertions(+), 13 deletions(-)
---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261215-sashiko-bug-fixups-3f769e95584c

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


