Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98E2B606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGDPOlGz
Received: by kanga.kvack.org (Postfix)
	id B950E6B060F; Wed,  2 Dec 2026 10:08:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B45846B0632; Wed,  2 Dec 2026 10:08:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5C566B063F; Wed,  2 Dec 2026 10:08:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 77C316B060F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:08:23 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B34F0C03AA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:08:22 +0000 (UTC)
X-FDA: 85499374044.23.FC51F68
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id EDB55A0016
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:08:20 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OGDPOlGz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224101;
	b=DUEpVG8u+FZ4Ann+tM50H6KNpY6dfThhlR92E3EuxHkYEcq3R4u+CGD6VrpB6WO93ozO+b
	BiZvL2DcWaMezcZHCD5YCbqelYvlASZBZIomfBVLH76L7AUc5CNMYuGClC+uJKliyhTkNe
	2nGyQmEeHd2RBg20MsbUMLLj9GU+pfA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224101;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A7zoj6v8rwekYOak1HnTStSxquS/9tKrJExgSTdDbHU=;
	b=zQ14tFjqXVaJODvmXzaORQUlyNWR6cpiIK9NUJnb0ZoBDB+AT2RhUyPbD6c8ujsmW0zK/H
	K1KjEvk+dsD/RpuUVmVzOGwND/2POhjGM2sXIiOXI6sCX2A7tk3/oFaOU534T9kQIlKJKz
	BEfIcBaSoydEgg0UDmQSbTThccOdTA4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OGDPOlGz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 62DD8626C9;
	Wed,  2 Dec 2026 15:08:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7637A1F000C1;
	Wed,  2 Dec 2026 15:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224099;
	bh=A7zoj6v8rwekYOak1HnTStSxquS/9tKrJExgSTdDbHU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OGDPOlGzJCo0kZdgq3cte1OKZvkDJ3pZVEHPc2rIovIUIIsHDIx3L5JwIHUhVqoxf
	 Jtt+oec/+k6fuRYzpG1fFXncOg3FHHLpmOhBpRxF/ZfE/UcmDEA1QluHHQCjklYVBz
	 dNMVR2fN1oF0YdaCn/lhYDOxkOlns/C8V8Zhv3UWEbWfgBb4eHHYqnfoIbfZp5c8rL
	 +e3SG41wDn8YHWz+ul8eYdWTKfEXyWJDxPHt5mBm39Sf/fDr8GXJxxc2GiflQSCU65
	 WoxcTmcac8wJZCD0AvYvMOIbux7NGuRXm0AcRDilnsCmZd6suT3YjdKn0m0vATHQWY
	 UOmzy6xVevK+w==
Message-ID: <3f646827-97e8-4b18-93cb-901c57158560@kernel.org>
Date: Wed, 2 Dec 2026 16:08:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio
 migration
To: Usama Arif <usama.arif@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
 hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org,
 tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com,
 ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com,
 byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com,
 matthew.brost@intel.com, ying.huang@linux.alibaba.com, clrkwllms@kernel.org,
 rostedt@goodmis.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com
Cc: stable@vger.kernel.org
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-2-usama.arif@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202142513.2951661-2-usama.arif@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: h5r4eknx5myg74us93hborcwybap7y3s
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: EDB55A0016
X-HE-Tag: 1796224100-698646
X-HE-Meta: U2FsdGVkX1+/mUC478tgze+r74UEn7JHlIkWLxdvCuXPeZ7haVgOlFMSFPXr8rbYRRoLcNOL3aQNBaXZovYoLVBL6/c5zoAeLMdCHT4M/EJvFipmbhdDaCiFTmJJ4+YvLZAafPUtM9dx4kQskLN35mj2NbzyDjjogZDqgzqjJZGGWaJ5cs4qb9NP3sfVlVXrSpeP5g0WzhbdIm0cW0aUY/fPSxsvmWI78JmVVznBkcOx6YWK6w8Ja0vVYewAjW20+9gJ/oh3LsUJMlCgsebYF7ZFshl6IuIdcbR1KVTrO/6X92ewkcqV87vZm1t4UNDN/42GLRxHiEWHYcVwkRmuMV9PIuR4/wK63nxsF4RnrqwykN0/fFqVpzWQHwKQ+qd83v6cC3Bo3vi3bAWfRVCKLMNy60y8SQXI/KuFzRaDsCQ/CikkenCrEFbVSa+EjSy5JHF0Fh7yevi1MmsgRJtm+CseIS501xaewaw7mLTWXu5bcLSKcIKW6Ss/9GklYesYsnT4EHeO6JPcgpovH5GmnBLfOCDI3DUQ0efRNySBrxCpN95XOHJULlQ/39OZDBnJpql+1KdpfRafq75+NmK/aM5Xjefi2qbJJ3qZ1Mp4tn+LYANbVAYfJDyCSzqR80WnvcVbuqabcSmUAxVFEaX7Ry+yuViQUq7bsBumHX9HIm2+eaBZDmfxwk+3Pm4pD938H3FJ22skpUSQgAUP0cwR+VJMdn7bzylilH6JXJvfXFiRuwBVtfoHwcCR2RUIIdZ1SxPWjWUpvAGxnaHvIKlt+jyvNzHM8HA7ljTD4ZArJxd5pixCeLvo75CCA0KtGDnMPpDrAnSw7z8q17aWmP7ASErr7AmMneBW9KdUrApYyKBxCpIH1GZseLpG0CF4HRr5HfwbB+3Jz6Lwo/JGX1YouWhzgIYvA8/tSxyrA0glOc5p9EaU95aS3aJSXQzu+UWLER/PSxGO3H3+3P7c5DA
 Kw3sn3iT
 gqI6jbyMjD9vqZB+dVZWZQvsZnx6cceje54Mq8YijIfwZ9UflwnNnY7kLmzyINhVWCxXc7S75r0eZem9tQjn2iQiCFz0OWkPS1gOXH0Al/qXIL5G/TC05nyyHeb1xU2IXGpE9RsIy7N0mYQo5htykbZqHy7CigcG+ne8p7VBdk4sHEBIWFYM6/UbEJymLpNF6MpxOmXlirNxj+yrYlAYjQ3bGe3Wlmitl/lxINzijdwHu5uv4j3Q2Zv4EuUgKhqE2p4N3lVt4xyGeWRxPNpduQ3VxNIwIAEA5WiEEySSunM5JdwSjMCP0XHD3sRYGLsOKR9ZzJ5UUEtoq0KPDVddi19u2+TXlW/W48Tn370FWHmwl6Wu6mID8Q6o/OkAei7kQaKabFS6dJ126+tcdQWuXBLaKa7WiJlo2i0Fa1vWT9Yk55mZWxCxpeNtRXuCkNZB3w1Z8mncHc+tHWFL8Da77RWX8KpA94RL2W+vBMctgWh1P4RFn5QnFE5EXiDZzQpTQJNZjr4tRLsR+S6OQpgfLZYOZA2zbbzFiJvfMuzap8eHH12DFF1iJEtjMh+MRMAt8D60dkI926GE/87DmqjpHlQRkK+ch0fAafoNMXgtjyLNSLkf0WpMOn3LCgk5cOFAjypTi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 15:24, Usama Arif wrote:
> Migration moves PG_dirty to the new folio but not PG_dropbehind, so a
> migrated dirty dropbehind folio is cleaned without decrementing
> WB_DONTCACHE_DIRTY. The counter leaks, and every later RWF_DONTCACHE
> kick asks the flusher for that many more pages. Copy the flag along with
> PG_dirty, before the new folio becomes visible.
> 
> With RWF_DONTCACHE writes and compaction running for five minutes, 1313
> to 1709 pages leaked, all of them migrated.
> 
> Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  mm/migrate.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 96b66a272379f9..81a8e46778610f 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -663,6 +663,9 @@ static int __folio_migrate_mapping(struct address_space *mapping,
>  		folio_clear_dirty(folio);
>  		folio_set_dirty(newfolio);
>  	}
> +	/* WB_DONTCACHE_DIRTY counts pages that are both dirty and dropbehind */
> +	if (folio_test_dropbehind(folio))
> +		folio_set_dropbehind(newfolio);

I think I assigned Jan a Sashiko report about this yesterday :)

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

I assume I can pick this independent of the other ones (this through my tree,
the other stuff through Andrews tree)?

-- 
Cheers,

David

