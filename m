Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0F0F606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uLs6636u
Received: by kanga.kvack.org (Postfix)
	id 3AFF16B05B4; Tue,  8 Dec 2026 20:10:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 360406B05B5; Tue,  8 Dec 2026 20:10:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 276A66B05B7; Tue,  8 Dec 2026 20:10:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 04F786B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:10:08 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 80552C01F0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:08 +0000 (UTC)
X-FDA: 85522663296.14.F28A170
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf23.hostedemail.com (Postfix) with ESMTP id 905B7140009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:06 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=uLs6636u;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778606;
	b=NfBaQ1qPExpoYI0zkMyy6WR2L56TyzxzJ1K88x+SKvHScfjzWpk2yxF3Skwz/5tOelWcPm
	Q/keRrB2p97DokzSOLgaYschtHqiK4iS8h9e82M3a4bRF0Wz01L+PKjt+jDzCVPTh4EY64
	6itWmUodLtJbVwXWpMeWxBNUNdLwsRI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778606;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
	b=qP0Exyqeer/IY+vJNQoWvtftr0orb4MVlXJ77G+1MRNXqM3p8SpYRn1TmNXIYVSP3Rsnwp
	XMoVwDc/LOTPK4F/KyW4/PkrATGfncvTLvAZwQ/1s9/vsVGS/HgeuVM3NFVcvx23o0HiBR
	8XxPOhD20itCK5ssV3brIgdIwxbGHww=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=uLs6636u;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf23.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5981c4834so2163167b3.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 17:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778605; x=1797383405; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
        b=uLs6636uUwkBqGR9LwB8y2M8HJbeY3b+8w13g5LZHnRbugryt3yOa+99N3LKr7823n
         ZjULAQCUFNAroxOStp/HHxNt2Mtz/0SZpVHXQOKFKcArKu8e2QuHS0ZTPtyiw877MxCw
         aMaQzdp7zXmbOY63//dczgaJiHtqab9qK0y70=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778605; x=1797383405;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
        b=bQPJizfCf5G6k2Zqt3rPtgeVLu12ONJBL/t7fLHuyBKbkfW/9yJXfmFAmQZZMBnUL0
         iiPUIqI4dLtlC/q7POiIxFrdkuzNFVosUY2D1piCcABWeMP3SEvPDi2G79C3ytiMkCd/
         YTJfYjS/IBL8LGurFuLgZNTqV7ApcXSiB77/gspA0wlzwklUNq0ZgAUeAUHqadWihmBu
         bj4Ab5TQhYuxlAlfBebaCZ8Z2T18ytJY0eqUZT8CTuof9vwEoDf8QrBm0ZyHOWty0cOJ
         A+dj8Y97soylO65Wc66npYjew8UD86GS+5AxqX2sax9tpvZ3rqRUGFxSmd2+E6uuKHh5
         mc1g==
X-Forwarded-Encrypted: i=1; AL+hErEEIGPBE8TLMeGZMS5EkCMi7KgeBSsQVNALm/N2AMz0QwiIbobv74RXYmEpYpD2dUYmTEggnDEcfA==@kvack.org
X-Gm-Message-State: AB4q+uEsx9VP6slXYvakxymcW0uVe6Jt8cNmYwq+d680UHekqvWC+ZHf
	hzK2vR0Q/3+nsIM16pAMycS7b00iCSm/10ElyxHv2SmNv+MdHmLudiKKKjiRkNFJ/dQ=
X-Gm-Gg: AZFdTZcWWY1zNBiU2n8p0cqbnZYvjSEDsaFROg/x3XnyY2EZtlXf6/CU4PcOQcP7Ku3
	Iyyh7dnfa+vIMcT+6G32zKPb32hZtpAjxYJ5PTRA9rabQ/EY1A2Ltbtza+c+GxQREiH3cO/XSAr
	zDn6p8hY8J4rUlGEneUDQTCSnjl2P+1J/WO04mxcPEyuCtXiMfBi5w0HmtXhDJz+ZogqBJ6Jpf+
	WDq0wjsMB/Xksz7nFPpZwxRdYqa6AucuCDgEkfY8t/03fzTxjbTgIFQEXOk9zu3PxlD7Zh/r+Y0
	pqAl3CyRcBAlKyvEtXDHfRS208DtGWQf6EkZmiaueTJ/8AM6tIcsD1S+C8MSj54nPLLuVD1v1eD
	ts+yEvYdfOVx+Rl6hGQKSMBZK8UVn9+w7puqnhDEzaRdH0NlWnn9mvRzUar2JDHnVPb0rCGBhiu
	gTIWgD2tTMcBO7q6j4VYjBI0V2u69KqvdxKUW515GGSCfZC3AgOE1W9BSfXkteYLZ9NFKhjJxpt
	9lI1M3cGoQF5FFToaofavu6ljzT7IA3tu3vkhICYJxl5qpszA4PQpaG9HIt0Y/lSIyZLh33w9W+
	lJCYq31Esy+XEGFL4aLTyIgyyKraIxrxfVC+yk+4o9kiQDMG/5kudf9TsgHhLnZk6JonhTZzfcs
	5oiTx4Iqeq6i4Ly2VKcSE8DIs5xE6OqKhTlKRZTFzDCKZ7yZJbl2SZ2Z3Xii71dVzgjS/mMkSB3
	6lWKg4YjmlYYC3VwN2ftyluSqNLkbZlo0uC9tG8qacpnzumvdK3k9NDWKG/MvSE3QrBjb3vD40H
	SCMvwximBSlps4Kkfw=
X-Received: by 2002:a05:690c:c511:b0:8ac:cbaa:1704 with SMTP id 00721157ae682-8b735a75044mr5938267b3.25.1796778605574;
        Tue, 08 Dec 2026 17:10:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73681ae13sm3572947b3.43.2026.12.08.17.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:04 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:02 -0500
Message-ID: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/4] memcg: speed up memcg_kmem_charge_page() and friends
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: szs6rhko89wj7tcx654cghk1cqgkcfcw
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 905B7140009
X-HE-Tag: 1796778606-170560
X-HE-Meta: U2FsdGVkX190Ilz7fDw5gKMmkXxnSLBEIJL2Z9jX/eLUf62TmWNYwY60GWl7qcJ3cpq6/R+r6QTAS3bi3hOefynXBnjHV3UK1vV9ATdQmkWZPK2YMA2Pd7d7V3Xo3y+xx+yAskENeSfUzZ6GMXWyrfXL/pOi8RkwkuVg0h1Qgkb2JgcWVXRkfSx09DcoZ71ghoE7XgS6AVvj4gIKtKBnrgOdz7/q7AMo45D/b7pCEta274Bda14cEoF24DjPyLZQz0OGpZMGsRmGPlAl0pYwy1nhRONdlI4kBlPZg9IiR2crhlJ99BbnDxv2HSLLUnBI54xof6gijmP8nWyCYcd23HekAzIG/wH4RXHaROJTuL3NuTjdjTesk6m30d8oWbtolsdLqD1ZUVtBc94TycHO5vs8foBSxyZcy8witM2sEENmmUsrkQlYtx5kseklG6D4zNRYhk9TF/lrW+0UtHC5/J+cH2GVVviexzoKe4WAdk6QtrtLFz/wWI+F93gTAXAULZUhnEO4yf0KFH1QQ3IQq6ERmBLIlIBRhQrwfZSLcaeM+nQXNze5dulhzGSpL26WhEQuFpx+Ru/iUTzR24TPmTdiHseib64VbpfD8NZ7VwTuYnuFsD4SmMv3IP9RQiBtruTntPlIvP9eJp8fm960gR1fGHFxpfI04XmlYeTmU2/OvzizKTFLlnxfNtVlVXk/Hs500CiasMjd/nxcIIV2JMZnYmcuQj8nIPo8JsRUGnbj/eZUbHynWGSWhcxbOF6jz68SgG/h3CiSHooZqNUOrbREBmKZKY8qtC7kiFrek66cd5ivp1Pq4AR85rrFVQ+GzXBcw+tDHI7a6z4oSxGIE+cjJmFumFeCZFp07FuHf/pXYcY/0cD89eB32lBJPtJcZG0e+oTpdu/HnSG2+Hyio4J+hsqrVLD9sEyHJszt2tafnVnUOSjGIAiLLR/QfSNSF/bNVK208EzNOjck6Ry
 nRYFNyfp
 6zYuiLjBIWhXGvywWGW2xq7od/ObrUyeSxPvs1+/fluJXmQXuLkRHLfLbL/fNGr3d8Zs66jyaMg+kFdomBTFFOPLfzNREfO/fOgZsjAHkwuns3GTELLp0YdMTUnj4DqPyKWrUrt6ldjwbqgpT5MTuQTtLMLd+HI0k7GsknvC3nawjnhtVz8cp0C4eGpirNE7QM8v4GKfStr9A39sQklaZnpfXJnFkvsnk5BHsdn9bV0jmxkWnugxRfhZA6dKaozdDwMW5q3+FBOv4FUfCFh+CuPTThpoaUwJFk2WrH3x08/ltBVCQjJtauAA4HiJbhud1YiwVODyNpwoqnfkOVoMv/wEkoDVsaMbmfXLEQRRVwpcSE7p0TOzZbUd2cuDvxlPV37ofq0cca66L9uhxLcrXDuk9cgdQuYJJ24G12/0CPBl4ELEDUild1ZMr2JER9bzu/3JrAXkL6o9C2aJjtirm6TlrkDXi5VkJD28ITaO+r0zVIt5FfGMFv0eTSMZkqS2l2cNZeXTZl7nBxg2ohMBWGK+yki4HLCWzW4yXyCrWxp8LnYN7wpC9iJwrB76yBem4Gv1h1DukLx618Q/Gc9uhMHSY2RE65t8JhPoU+DuzG69aneR/AOLf3+ocsFMLOlkLuy1hAEorQ3qemnTxhJAtM0NpGqTXBJzgRqF/AkDRO5bdMgBBHE4R76h5pZikB/QFTYZUPNajSy7BeD4rA9wclrmcvcnPFJeg1DWKxC9PZLseAxLXYs2QvvB9GvZgpAGxTyV6t3Yf6stE8cfZk8hFSaMTTyUD9ZgvJ+PoQ0x56lR9XpmpHVnUCrQiQl8XWu5pby2b7cgHvaeNUfMVomclCjl9lVFJ6+eEiSqSTyix49NPkIE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I have been thinking about adding charging to copy_splice_read() path and
found it's quite expensive, perhaps prohibitively so right now. For
example, in a cgroup four levels deep, allocating a page with
GFP_KERNEL_ACCOUNT and freeing it again takes around 112 ns, but one
without accounting takes 60 ns. Tasks that share a cgroup also contend on
its page counters whenever they free pipe buffers or other kmem pages with
put_page().

One issue is that a kmem folio that is freed with put_page() is uncharged
straight from the page counters, without going through either per-CPU
stock. The other kmem page charges and uncharges go to the memcg for every
page, because the objcg stock can't hold a whole page. And the objcg stock
hands back anything over a page, so a kmalloc() and kfree() pair that
straddles a page boundary charges and uncharges a page every time.

Patch 2 uncharges kmem folios with __memcg_kmem_uncharge_page() like any
other kmem page. Patch 3 lets each slot of the objcg stock hold up to 32
whole pages. Patch 4 then charges and uncharges kmem pages through the
objcg stock, so that a page that is freed leaves its charge there for
the next one that is allocated. Patch 1 is for test_kmem, which looks at
memory.current before the cgroups it removed have gone offline. It
already fails now and then because of that, and would fail more often
with the other patches.

So what's the catch? There is a small one, in that up to 32 pages in each
of a CPU's 5 slots stay charged and counted as kernel memory after they are
freed, the slot is reused, or the stocks are drained. Patch 2 also changes
what cgroup v1 sees when these pages are uncharged in a minor way.

With gcc 16.2.1 on an i9-14900HX with 4 levels of cgroups I measured the
following pipe throughput in MiB/s for each task:

                                        before   after  not charged
    alloc_pages() and __free_pages()    112 ns   78 ns        60 ns
    64K pipe, 1 task                      8800   10583        11011
    64K pipe, 4 tasks                     5999   10381
    1M pipe, 1 task                       7052    7832         8527
    1M pipe, 4 tasks                      4822    7511

With a test patch on top that makes copy_splice_read() allocate its pages
with __GFP_ACCOUNT, splicing /dev/zero through a 64K pipe goes from 15018
to 23086 MiB/s (for comparison, the root cgroup does 25268 MiB/s), and from
7198 to 22261 MiB/s for each of 4 simultaneous tasks.

Joshua's page_counter stock series [0] changes
obj_cgroup_uncharge_pages() and drain_all_stock() as well. Patch 6 there
has a comment as context that patch 3 here rewords, which is the only
conflict between the two. They build together, but I haven't measured
them together.

v2:

- Charge and uncharge pages above order 4 directly, as before (Sashiko)
- Drop the noinline from obj_cgroup_uncharge_pages() now we have more
  callers so GCC leaves it alone (sigh...)

v1: https://lore.kernel.org/r/cover.1796670031.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261207141943.3506310-1-joshua.hahnjy@gmail.com

Chris Down (4):
  selftests/cgroup: wait for removed cgroups in test_kmem_memcg_deletion
  memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()
  memcg: cache whole pages in the per-CPU objcg stock
  memcg: charge kmem pages through the objcg stock

 mm/memcontrol.c                            | 139 ++++++++++++---------
 tools/testing/selftests/cgroup/test_kmem.c |  44 ++++---
 2 files changed, 108 insertions(+), 75 deletions(-)


base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1


