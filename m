Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF862606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgPiAKmc
Received: by kanga.kvack.org (Postfix)
	id BD0CD6B05B8; Fri, 11 Dec 2026 12:43:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B81416B05B9; Fri, 11 Dec 2026 12:43:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A96B56B05BA; Fri, 11 Dec 2026 12:43:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3AE916B05B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:43:38 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C0E5D40B1F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:43:37 +0000 (UTC)
X-FDA: 85532424474.01.C127EDB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 27E7D18000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:43:35 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GgPiAKmc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797011016;
	b=dN+cgQff4G/ee231tuVBfIHUQUaWg1ltDdOGh/TMMuejs5qszP0ORTE+pzpC7wHJBx8RIR
	YoKQ4KCoKxglmYoqEPGh4c+BOW6WpaxhLCA1JxRlo6NkQYjFt5serz/8hRYq5/cAoET+Sl
	L5Ci4bULIAy+b2IAb9K4etvfTUBxEag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797011016;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hSEjQ56OjDgglcT4/42mztkcRvRm4WZ3Jkbo0NFF1Dc=;
	b=mUnfQArPNYFbNZ9wxa+2ikSq4VhggqFLv8nIwIGIHdMxiU1pqyaug4IoFlb9Pfasiu4F3U
	pVLuUnjwi3S95vygtDdDwv7vnLVw9hWSqhqaGP1x4LXgkIbbj/KNLVgpyKe8XJRiBLY0Xf
	ambnTV9woilNTRqdQbkGysSvdNPbXV4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GgPiAKmc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55089441B9;
	Fri, 11 Dec 2026 17:43:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C358B1F01562;
	Fri, 11 Dec 2026 17:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011015;
	bh=hSEjQ56OjDgglcT4/42mztkcRvRm4WZ3Jkbo0NFF1Dc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GgPiAKmcUv+t4myhCc1riqyZVsLM0+1YD4p4A71rHsyB3QDpdlwcFrbN/6CBKpPmj
	 eMpVkgTUOdMyG+WWOWoOcq9LCCrjdNEa8io6+/Itz6hfj7K11aiA2MtiC0EaOPmTZW
	 FRKmLK5eT+cbJJzNNlRlqOfbuK+xRKIvgIeGxkQK7GQ0CG95IXd8m+ME+jxOfeTTSf
	 FtMGHZsd/1MzDFMWSeKmW6mCei3yfu/oGWtRISaYx4MroAHe9rQtOMOVt2vkSJp2jp
	 CqXPzFm1332eoZZezsXPyE8mw/GDwfMCrVQp+eUmXyN4pm5gI3jS17SzqC4/IKQMB6
	 VJhXDr/TT+nMw==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: kernel-team@meta.com,
	"Harry Yoo (Meta)" <harry@kernel.org>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>,
	stable@vger.kernel.org,
	Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Michal Hocko <mhocko@suse.com>,
	Danilo Krummrich <dakr@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
Date: Fri, 11 Dec 2026 17:43:30 +0000
Message-ID: <179701100621.2696074.15415822543743473254.b4-ty@b4>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 27E7D18000F
X-Stat-Signature: kwuxzo79ui8qjp7z394mtdwgd6q3rz9a
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797011015-330182
X-HE-Meta: U2FsdGVkX19ieKki2NA+L5PJiW+n9zzP+3gSNg4AgnqDMbb5lwmwLKYMXcreb7OzNqa31ZVUS5ZCh7zNppZm6Tsyadsl3UadaN5u89bZ5ItmkyVOmuQxAEX77/kuuy5kDPhesjZjpkRFu3q5sxwDaUELexTjOqtClKxv7bCqEoMGybNjpz5u07lAAxebof/Jybq/JXV75bPEergq2WVxoOdHp/yCiMsmd14TKEwhFx/mbau/rpemMIPb/HgN4KRH/WWXjwZvYfmart4pIkbeD9weMc7StBDSpjioap3RkdyvNXSgap/tTBXlKq3wHKzJxf9mBOBklBoo8zgxFqmq1LD8gSE/QptrziYIslGmqgGIXmb0r3TpqifGyb5roBBmrqlAt7jhwPm7cnMUIRPFIJ9ydFQQpOhGq9Dyrj71ubvkBavSPGvwy2hpHtZPl9XCa0y0R0v8EVd+Smc9zEdISaIa2Ad12xDbU87d1YsnLmGVUaB0KyDGK9HDoczvPrWgA4xcWfKz6dqDbFU4dlxwN9ihwja3rjgsiLjbx8NF55f/i4DXKTxUTTDzETeskNw1e6yBnIZKUkH41vsf4SImzEt9rKjNhlvpCujbEo+xPsHHZ18qoZCvynmY4ZvdWA/3UYuS5sQA9mFd5bK3H7sveFIPSunDT2BYpH8026IG5P+sEIVh/ny5iUrAUcDYo/77RmlHYTyr0MWhTMQ3ovqAGEg8qHqF++eJnrI7X3OpP1nZtbtBLrV+flrxTeunANKsWTuWi7/8ycJ3nzem4gVhaGuC/X70oOAAEF3scrURpbNO3hFveFOeuXnqMa1g/VNPKoIir2532vWrmH6VnunmG3pTh+p7iUYexAK25YeigvDO38bsnishIN14qB0MVS1xnbC4j0f+drpKcTYtk7kMFpMhalxhc7o6yPeWVVUUxovRSxsW2Nxwk1nN4IS669Sa4Pl75j2JwH73YlLIJdq
 RVJkKfIw
 B6uvLFNT7gEdbYHPnFmnbzwUdk7yDVKr9R/vwmF41IRQQFD3QxZolz3DJQQMsNNgSBVDZ1qbQCU0q6+oY/t/KMcyHrc9yOl5pz0Xf7ZikpH/iy3FSxVgDssjUTsrqmH7nfllG3xcoBgHZ60ssAVxFQC8NeDgfiF6Mcgyv2bQuyaEXsIIvGdaZU6FuvgNYJf15ZwV6gFiTW3eMtlam5P3hj/28q4aAZRZQ3cEUDrG2a4QGtDL34nK/yXq9YWh91jxW3yqMI2S0twe1hKLCMMpzUw+I+lYKZiyOVzbFrwCB71gX2dXvIRj8+8YtjP2ctQ8ZVqfDhQIKtwDgDH2uVYU9uuzeBPvda4qdaGEEuoE5tTsV9EDz8UtJil/0Z1f77jFCZUnbkjvh5h2yaiB7rhaWZUnowa0qUz++g8w44kT7D5rqsKuIC19bz9OqCPpRnHsZgZt+M2fe1LX+i1EV7gffNyIe/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 17:03:17 +0000, Harry Yoo (Meta) wrote:
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
> 
> [...]

Applied to mm/slab.git slab/for-next, thanks!

[1/1] mm/slub: copy only the requested size in kvrealloc()
      commit: d0ec749b1e93afd94b9413f3bd171c1577fcf842

-- 
Cheers,
Harry / Hyeonggon


