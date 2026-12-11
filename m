Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16F7F606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqChsmr0
Received: by kanga.kvack.org (Postfix)
	id D45836B05B6; Fri, 11 Dec 2026 12:18:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1C966B05B7; Fri, 11 Dec 2026 12:18:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C59796B05B8; Fri, 11 Dec 2026 12:18:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A23EC6B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:18:04 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 39A6BA8858
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:18:04 +0000 (UTC)
X-FDA: 85532360088.03.198A5DE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8C8201C000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:18:02 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KqChsmr0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797009482;
	b=Gc+iYH0s+TbZBuzs/sjgSLwUIJa2eLKZeyHMaWa5+kWgNxXlB3Hohmzmnppp0Ytf0ZIhah
	5UJpSA1yvj4v2r9Y6tS1IXjSVSie+qBBoI2KVAHKhZDHNKM7kf+Ja0AoH75GyEYSLoH/qn
	UzfzVXZ5NSGvrwVcyTP2H6OlIL781C0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797009482;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GjoetQsaLWiiDvc8gtfvM71nouttWWw+fO+4x4z4LoI=;
	b=38k1oJZIHX73rgEs8v220xNyHUFLvxPHMHk9/6d8duyH2JJPeYpsarLpwKFz8hyt8FbLqX
	iKp32cWZiEjA2TUKEetMZUOx7ChLrw4/8lESrA20sp2WDIdPE5GhhsCNTPLGBuAsQZVUq6
	m5fwaQhU3n06oSxb0VkYLArZi2B7nW4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KqChsmr0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C8819629DA;
	Fri, 11 Dec 2026 17:18:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE521F01563;
	Fri, 11 Dec 2026 17:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009481;
	bh=GjoetQsaLWiiDvc8gtfvM71nouttWWw+fO+4x4z4LoI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KqChsmr0iVJrqkvCx1BSHMA73avTLt6oS+pBjRry95qI4JU/itvuBehdlQqTw04Vd
	 86mmFSWO7l1+F2kiJkJPknFUby0xAME4952rwn23Wy+01KH+9HKZ8SVgWzAXifjb/g
	 sJvc2S0Qqy9wyXzp7e8iodDyXImh7wQjlRNDwKh5cWfTP12ySA0nPSmHkbBu5sPCnt
	 A9HHQEqhjUIPxv/9xxq1M/qumRdifR7FHES1TbbJSdGVV2OvxT31w1dDX1i5PkLxWM
	 1aAaULoTaJ/jyJBJASzcT0eGu3qQR9rgvucN52eUVjNg4J4BE6ZOh5YiokFJr73pTC
	 X8O7R5q6cFT6w==
From: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Down <chris@chrisdown.name>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org, 
 Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org, 
 Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>, 
 kernel-team@meta.com
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any
 more users
Message-Id: <179700947511.2758.16466174603911840036.b4-ty@b4>
Date: Fri, 11 Dec 2026 18:17:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: bnzopc67nmw9omtpdjw9ce9futdhdttn
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8C8201C000F
X-HE-Tag: 1797009482-288430
X-HE-Meta: U2FsdGVkX1/aWF67ZwclvtUmYF5qfQy7gntCzbJATgKYzIgBsT1Wgl7Akxpepi7GT6hinQU2Z5KfA2pXQihBDkW0BYhxoWAKm0FRaXhcmByBrGCtDZ3ruHNdcXAnWedly98dLJr4KLIVK8d/YP73yaNMGhJbgzNJq/qzbCs74YUPUc7t9aJYC9nZHmklquaWDWyUOWmoOy87Ml9IbFA0PIOIdXgQs3zx2tzDLOJeeR+Iqu/RNd0UTqTzfPxG5RXlSX+HEKfIDhb+RNt1kVNiKHmojzvZ8evxU/B0poEeYsBlvSc5rFszan9P/1qRjo9EdxGLH4bfs9wD2kW1du5wqewo4UJHAH81k92pBYefOQs1R2U695GidZ5lGR95ojc07MTWCLw00ZLu5/xucHygMdTpNKNLBRSkv4kJCZcON6U2cfU7CVAZyMy91vYdbxYCY6Ya87QIS4agHfN2Xis5HlaRIcDr8xBUP5S4NYx8Xz4seqvEnkcsAmJkK60x5zVUagemzat8jKJYkPsrt6kYpMGI66nsNwFptQ5nYgp3OuX68bR1cLDdIo/tfXpBfxFnA3gPb70770jGWtAlIl03cNa7zEZNLMNfQmNMtePAupvnUPeyf8bqR99erN6odS7lau53cbCtzRidiIOKv1LC/LR/2dNTm6mqy1ZXH45/QHDnxxoqP2AZt/xoEFzRTTV53m5AXP/G80PQXRGieP2vZMF8qQf7s2FfcvKaEQDx2VEYvQbK0BJdWeX+NHQB6T0VOmBtUGNo6uNAF3gkHoJ7eyt9P6dPT/KYsHwK5zrkVXrLbR77pOCAfdYQI6i5WmxhakdPF2+4r4xLq61YNocFX0o87NypVly+rzNytzGGiPLs4EK8Oj0/SK3wT+r4RzScswmMxsHFf/JyteQsZiuaCycl7r1HwklMXa0F6oKsvOhZkKkaEDB9jD35eoK5g6mfyFC/dZGWDibolwYVwvu
 zFllwjj+
 8VGYbqviNbOKvwJar9cqIGCyJL5YBODWYidGemg1DmQB6G+KOtTfTXTkolR5TbHJE2w6UQeHTbHGHi2RuFY8rxx3Z+1DLsASy/zqrU/BlaJO9icxEZm36hQjnqwzODMbHMuJBtMDtGSCLLzZlfCZy0N84N6Up6YwY8jlIoS48zpCb4P/hXLb3tQ8GtbATM/jVzIfyruXpF4uB/UUPjulgPG2p0x4jQmAsP4+Fq5u1oWtw9Wymk0y1jXo7qMadsrNb9mBFo4D1sousI/9Amom8ecZ7KwYq06uhxhUWlkSVml3fpCvOx/Toxb3YEmPskGKcACeHb5+MY4FCS9+LQktp1EHMJzxld1bgX3a2fHtwFRQhqVirnS/j6vuERm1IfmrA0HaB4K2Q2AfMyvwdlnjDxSPPvmOH1AMaS7BaIUD0vZC5BYsXwSqEt2myUggc4RK+2Td6WUykKeVqtOaa+KWWYlgcA38iJTAbA1Czvi0zIJxy+C6vnXFGHXNv8OPx96BGDR35qprs28XeZA8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 23:38:10 -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/memory: don't let apply_to_page_range() get any more users
      https://git.kernel.org/mm/core/c/576b1e39

-- 
Cheers,

David


