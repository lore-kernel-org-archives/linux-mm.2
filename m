Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E9A7606A689
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLOoVreE
Received: by kanga.kvack.org (Postfix)
	id 62A556B05B3; Mon,  7 Dec 2026 04:33:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6024A6B05B4; Mon,  7 Dec 2026 04:33:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F1A36B05B8; Mon,  7 Dec 2026 04:33:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 273E06B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:33:30 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1F54F160930
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:33:29 +0000 (UTC)
X-FDA: 85516674138.30.61EE0AA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 5BFA7C000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:33:27 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hLOoVreE;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796636007;
	b=IUxT81qPQnRpQANv6SZDfqda1VIjbGaHlIS62jcwco5yS/Juzs1SaASJosZY6p/aEAw/dB
	CSqmsRj9ZDUINPwDFaMpavdTkKN8M+O5VhdbrULwvgy7AEgUXKGxNy1ccyxbzOm31g4fZ6
	+Z6iPVnwYtdsQOYKEA/xpeJ5Uc+LXJE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796636007;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GhfhSmzavsB+X26c11kmPnICLGXde906YbUw2WNYMZw=;
	b=1U9eFEgk6dx5VIsDX+HzGM7P0eUxZN7thqLQnyG1/L85JVojRPAsgnvT9Ct7I/Cr9jwd81
	zT7LLFUL/MupbsBeKVfqVmm4eydPRHEj58Hw7IVSyr09SEur4/GaTY0uFPeTQkALgUcSqi
	NqLmGM3uXeVEa8DUD/R3Qqv7I5zfxTE=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hLOoVreE;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 951EB40A27;
	Mon,  7 Dec 2026 09:33:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FC591F00936;
	Mon,  7 Dec 2026 09:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636006;
	bh=GhfhSmzavsB+X26c11kmPnICLGXde906YbUw2WNYMZw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hLOoVreEVPKNDddOFq8pKcyGLrJAAh6STe0dwAV8y1TDELPg+kvdbG5RgvL86Td1C
	 Z1e3rm5chpKJNs1YFntoy4vYIHvHkgIScRljnPQCYki5w9bgv+fl3MDSl8gBiCyexT
	 x3BZI2gQ7A2zh6WCIOUgaPdo0xnp7EHzbwGcHwEa9rZjqZQTj3AKFNhfE3J+I9XBC2
	 rE+N+Pjd2n0cpxFpK2SGs5nDmoPgXJ71JXrd0+0I/T4lbTPmRZoyYJBL4/FPRgRZmC
	 yNf7vhQnJt2qHqIP09M9g1klbxRJrCDnIIYtQVX+Bbyy07jzb86etgHV4foKt0s8kH
	 1MNITlQrk/L1Q==
Message-ID: <b4800b80-98b8-4dea-952a-21f398504750@kernel.org>
Date: Mon, 7 Dec 2026 10:33:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: mm/rmap: reclaim of partially mlocked file folios
To: Tianyi Chen <hi@tychen.cc>, linux-mm@kvack.org
Cc: Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>
References: <20261206071834.20203-1-hi@tychen.cc>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261206071834.20203-1-hi@tychen.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mxqhiq497ion7ntk3w7fgkjaoswrha6y
X-Rspam-User:
X-Rspamd-Queue-Id: 5BFA7C000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796636007-309957
X-HE-Meta: U2FsdGVkX18214pIRLYIqkVn48ujjWvIBQXQNIJvWHECsixNaS4ZIgSrNPLWCKv92vMXiHJm0pqwHl+dR+fXRp2MGbZYyCEgEAobhUzZn7iyBoGp3ofdojKL8/m/PJ5THUfGismszLhkF7UVBJgiT4/xT9Gb/oMphPEHPCxDjXH69Jj8xBB/fpIFw1SUGlnBKOyBt92hIetAl4PaSrBZnumaRLbPj76ENc2+RrkCoGLZDt87+GZlaN/+QLQc8mwe1yYo/HulO8H4Qp+//KO/X3hOHfhUO2vT98UnwO0lGhnzHN7WGZUv95rYftPQz9DJpe2OHwIQ68iFzRUr+5NE2BGnclmQoCbgbFWfRkbWG6RfHe+ttctWHs4Lb0b6V6OcE3D8gd5nJooDdRj6nvFfBhqTY877EOqJstiRSCoj4RoC7xmWH+/ZPzlkO6UIPjd4pqILj6i3yUXrOJ9E9vVezkBTU3DVyWwJ0SLrdhHECTvZyMna47gbApNyDd8c36DUsvCm2Lz/690WpN2eyzyUXvcULoPo4Y4wtQXKU6gSH6fvCX5moZc/+qOv2Zikx1qZf8oT0zMq5hXTTpIjaEQO4daV/7PPWynImwqdfJvc1eYqSXtL+MfbnGEgW03v2P/HjlJKRGQ09yNtWxTATXAVOG56B3ufyr8+wH4Qlfn4mkvxoN6XrZxirGCPXunpHtfbyy8NxgJez7x1xTgYD2hotGTm2sGNtaDSuN8N118YSTFr8mdYNHVZb2gVmPiirvTWzO/AWi8MDwx7Fhe1PMEMa7aOVvn5f3XSkhXx4D3KbE1yOhh7+tVmH5YfOhwzRZdcZlFa/fkCNdOd9jYV79q4ej2zkphn/oTbNIxiGpn4mV/O9C4Av97N+Ucxc+JKnc3aMK+cPpofFDW6OT2o3dj6uzHXwHac095g5igCHo8YsclKzbxe1nwaJ5fUwL1bJX/99HxOekBxepVlgNvqbBa
 O3BlA/oq
 cNEpsgj4yZgnPNAH6YRfqbqnoRP7o7rYwmzeH5s1Zb5MLvkb79+sWRQ0L2J39qCVYwf2Nr2LxZzb5yNkJkWzzsdirNHKfvcx1iged0nhyBODf4+pPtGTu/D787pI1bXPf7JuBxaU/F0FGdMNabn4M5P4Fk0kPiDZgatfWYL1wN6geTs5goWkcNt0NFzw0K8eV8mHzQcShwwwktdm+PuGLBiDgyGgHsnA/wW3h6d6ova8HFUgeQEB/5XMbwS+PRNO+pjzWe87ylRXPTdiI2XzCdsCB657vtz8qnHK8kcBzos2o+/Rf+veszWQvZujAGjpsgxklxf8JycRt4FfS//F+4zmMqCywokIFWVyeDNbQLnErOLGYpOyIlKKDmbobNARx/cXl7v+OSfs+HaV//snibUDwyCQbgTEsXvPW7XMoGjFYf5aGGS5QaCyiepCEyec6yXksYHZ68T9VHDAzab/dJlYeIMOg5gUoJqyRD0+DlnH2uks=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 08:18, Tianyi Chen wrote:
> Hi,

Hi,

> 
> On XFS (19cc08c1a6a6), my mlock() range ended 4 KiB short of a
> 256 KiB folio boundary. That last, unlocked page stayed resident
> through three MGLRU reclaim passes. Without mlock, the first pass
> evicted the whole file.
> 
> The comment in __folio_add_file_rmap() says reclaim can split the
> folio and free the unlocked part. Should we clarify that regular
> file folios can stay intact here?
IIUC, we didn't reclaim a 4 KiB chunk we could have reclaimed after a split.
Splitting has other downsides.

Why do we even care? :)

-- 
Cheers,

David

