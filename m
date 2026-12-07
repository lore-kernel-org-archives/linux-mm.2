Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6841606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAGgNTE7
Received: by kanga.kvack.org (Postfix)
	id 826276B0600; Mon,  7 Dec 2026 11:15:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FDEF6B0601; Mon,  7 Dec 2026 11:15:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 713B66B0602; Mon,  7 Dec 2026 11:15:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 17A066B0600
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:15:10 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8BD7740A96
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:15:09 +0000 (UTC)
X-FDA: 85517686338.20.C2F3A1C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id E82A1180013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:15:07 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YAGgNTE7;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796660108;
	b=4y3yLH03z5+AaKky0aO3AuI+ZwmaGdYmc6aQSgGFXanfuLrjS6amUKKY8zois5aWQ2+bq8
	HvTPBLXgutwtMsnjwBXHuaOuh4IfiBoVwVJpzCRElInaDouoy5H7Wj97FKblvldF7vPj8F
	OP2gZIyf9rc2IzsHxmzwKpNr2yWgAFg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796660108;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AGWdt3nuqCIVBxgVlxJ4oDTWLc3FRMKffY+aoK0wuDU=;
	b=7dK29R0MMRndn+sUgjRVLYqxZtBIbxCcCmJGyT3P/l2Be27tZO5cTCWJk6G3mwnVJTuiP3
	q7aZRXpjfmh6Age5QLkBArqkNiBcz3r0eOydjVGccOBd8QSKOLLSY/eqyEvJrF7kYmJdL+
	6WyBOzQkcjvE1esEEQgvldG3xkxv/Mg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YAGgNTE7;
	spf=pass (imf16.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83DFA622A2;
	Mon,  7 Dec 2026 16:15:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3FF41F00936;
	Mon,  7 Dec 2026 16:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660107;
	bh=AGWdt3nuqCIVBxgVlxJ4oDTWLc3FRMKffY+aoK0wuDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YAGgNTE7/XRQ0tgXldPg2FTaqiGMESz1iNG+tueNb/bu+Ecg0wCRoAfBILAKsgkAX
	 rvOOxG7yueh43dW86KhagMzLBLJh3DVfiiysBBl/wf5kG7JyWVRkXsLhhYezURupuE
	 DelriyJnuz+GQX/Ohj/S2/FSDRRyI0kgtAjLxwXxlYMvILL5wWK59WN75NIs3wW1rv
	 1DNGtjO482iva/CbYRSM0dq9MobBrj44gIy4sxg+Zm3YwGuywIc1/KhaLOCInEhRnq
	 2U2BU6YPfvobozNwUBwIm6sFN3B4dz0X5oL0z7Wks66TyQrVhyVTeR5fxNZvxuNwh9
	 /nfT81kjBl8bQ==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: kernel-team@meta.com,
	Hao Li <hao.li@linux.dev>,
	Kees Cook <kees@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chris Down <chris@chrisdown.name>,
	Koichiro Den <koichiro.den@gmail.com>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mm, slab: guarantee kmalloc alignment for kmem_buckets_alloc()
Date: Mon,  7 Dec 2026 16:14:59 +0000
Message-ID: <179666007836.2350166.17512974612604935081.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>
References: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E82A1180013
X-Rspam-User:
X-Stat-Signature: 4r9kzmazw8uoir88xqcoc7sz9ye7xkc5
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796660107-925943
X-HE-Meta: U2FsdGVkX1/NmjKC4rXiIJooeElmnPv1QqhdqSCCjVt2G1egV3+T7v0XsA9VQ4V8N8GA+oFKmr7T4Ruu0MqYpgMlxrXYYyXKpfJAPDXnOLbiorc/YKyPDbkEXKZ5TBZ24iubnBZZ/JabUwcBfDapKv3rSDGRFlFmEvY4mmAmJT5N1k1EV13PNT/bRBwecxW7BQr2OpUdi2MAlXwxHCZqtOm36blNkppV23Vz4glP1cYJAn0LYHpng2myYdQG2uKC1ZmvcSiU5bxQjAvP8mv6+GHACCJ26fqScBp3jd65yln5/LuPfdkgff29f8VEW0YhzFNzJKxxqNMfW+DMymydGPFxYWmBeFOrSN7W5D6aF2iDeLZhzazCCLpUPxV7P9GToCMEbJW1c4iUg1wUmjKK542TIigsdyBZQ61k/LDkWwjdRbF+AFFf01Z+jxUVV9iRW9YhhRfrc8AU6saqkNAJsGdgTyIw/n09VfMRPBaKKnJc6ABiBtpy2vb1Yju16CindZX8J+VFBkxiljymo7bQfViwVFVud/VgSOw2dvkq/uEh0bPeBupfqcDmicpWFNAzm4ZDYi204NUwtYxkcPZwnh+8uWghxKFlXvSyVfJSWeK3fuTKlboON3nYNkj1/kHgTkgBOz6wYHkSdhbleWIOyK3NExAA2clrXyUkizVM8bIODRtKLfwKEyvhhU/EJRrsAjtP5IRiPgzgcdtIzwK522D+hG4oO9o/Irf5kpVrvIFIjmKEtguuFeyhK63UarUGBLE8/x+vRDVpjgC85l5R9ggoVx2+nS2J4S66PiXMp9s8Id6vwlYvwnIRirSy7ROrLiSHOJE8JvRwHEdTkXOaukwYMRD2BZU2+55XdnWg0U7yX7UdAy6YOeCkh1w5gmi7MqJNf+1jwP89K3shfx6MFfeBKSXrhexkrhOX9t9UEtDS5sFiP9XXH9tp+3c5NqSWUxlNP3avzZTsGl9SoOo
 +MtT9tUy
 15bAMU3EiU6tuboaeYbuLh6KT3cd6jLZGQvSy0SyEMZXyOw6p5l5fp2GYEaxCWaaTkNYFRf28dvPYZI523vpIwYhmz6xHW3cVocwydsbFX3+nPy+bwuqRew3DaJru4/xe7qPRpYqCs23AJlzigQTrRAl6fSohZS1QDfNBE9iyMjo5RchiIt3elhq+/TYP7/WYM9eMDMU9iE4vk9IUbqJsFPTI4NU0gG2aZarZMLi6yy5PUq/64NCr8LjT7SzwFgo7FUWpbUKQ2pLs6PL3xg2rRuPrPk2T3GY4hLA7hPXzKJLusOylcN5BuoLxKd9Dm9Y9N3HHEELi6vnv6X6jDHWb3ZQwn5/ZzRdiycPXexF1sXoDBmGFJQTvu1wx+vYOudKwRJpEgt9L0BE6dt2UjedLHsXa8y9swCNjtjSSnvYzseYALqS/e9mjBL0uoDYwXi981TsFujS8xrvfAZpjz7uyYGoyhoXHAZ1ptsvMNPYFG+5wcDlsvlbbQgTJWeOOSAutaW3d6FlEBATAU4VaZMhu8l+46dxE2H5Cvn75bLMzkulF8mWRe8W9AhdhJ4Vb9PgQBH3A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 18:17:19 +0100, Vlastimil Babka (SUSE) wrote:
> Sashiko report for my patch suggested that it broke
> __assume_kmalloc_alignment for kmem_buckets_alloc_node_track_caller().
> However it seems to me that's already the case for kmem_buckets_alloc()
> which does have this annotation but indeed the buckets are created with
> no special alignment.
> 
> Since kmem_buckets work like a private kmalloc() array of caches, it
> makes sense that they provide the same alignment guarantees, which
> actually goes beyond ARCH_KMALLOC_MINALIGN guaranteed by
> __assume_kmalloc_alignment.
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/1] mm, slab: guarantee kmalloc alignment for kmem_buckets_alloc()
      commit: 36530e70a1fa3ef9858220d921e125e01b657788

-- 
Cheers,
Harry / Hyeonggon


