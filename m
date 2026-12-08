Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD14D606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=umN1dSEB
Received: by kanga.kvack.org (Postfix)
	id E8BED6B05C0; Mon,  7 Dec 2026 21:59:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3B746B05C1; Mon,  7 Dec 2026 21:59:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D793C6B05CF; Mon,  7 Dec 2026 21:59:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AD6956B05C0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:59:56 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5F760A896F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:59:55 +0000 (UTC)
X-FDA: 85519311150.28.7198151
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id AD355C0009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:59:53 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=umN1dSEB;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698793;
	b=12Ey/Z9qEmuxFjrxmIHx7sVSN3lJqZvaq4IktovE8USxcQAmR+33BxixkLmqRf3vPtcdAL
	TZaOXTxrlEYuVv3XegoKgASBq6b0nJQJyS2n6ocuagaDh2jep34WpWtlyR2td2Y1md1YM1
	yVAPWzJq3+XF32NqgrO9qiTEgTYKR2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698793;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3p/nsu5QKaLV9493dgL02zUC+6V4T2jkxJ2rKOJijwc=;
	b=8fUjKOR2mjZPApwo32WMhOmq0jViNX6xyXZQQQBeyLPKU3VGAd/Z/s10BCwoojHWUZ/Jy4
	du+3wyxRril6BfHg0NxPDTOSr5yF/rBMSZnjF7or+md4K2rBTcobCHEuAk45Tp2SjiyoxR
	8if9ZWV7k8I+QT6tRY7i5pU4I5w5dTQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=umN1dSEB;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A942840A64;
	Tue,  8 Dec 2026 02:59:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E641F00936;
	Tue,  8 Dec 2026 02:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796698792;
	bh=3p/nsu5QKaLV9493dgL02zUC+6V4T2jkxJ2rKOJijwc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=umN1dSEBjKC5CNDy0V3xUu5qoN9s8u7ejT2MQUkg8bpis1XEzZ8q0TvBowm8YZ9jj
	 TsP/pgXm55qkc/+3SY+JK/ZGOH/etP/pZ3Sqmi8vISeGQTcSWmAgxRDMkYo9PksWZu
	 4aTIB+PGATCvHTJN9JdSIKBMDZW54llT8yNDcqWc=
Date: Mon, 7 Dec 2026 18:59:51 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Harry Yoo <harry@kernel.org>, Kairui Song <kasong@tencent.com>, Barry
 Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt
 <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 kernel-team@meta.com, linux-mm@kvack.org, cgroups@vger.kernel.org,
 stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-Id: <20261207185951.a0ed404bf5ae3510967811c8@linux-foundation.org>
In-Reply-To: <axdh31IhAVHrPvkS@fedora>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
	<axctWWujs0DKWQF4@thinkstation>
	<axdh31IhAVHrPvkS@fedora>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: her1ddks6nf4x33brhaeubksoetgog9i
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AD355C0009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796698793-471968
X-HE-Meta: U2FsdGVkX19tNzsM1baKB2NwCmXjx3jUUfmsUpVxr7MAJritdSaEgMhgPczVqrAWKqL+Pwhg4tT6E4QwrHKimEY8nTWBABlskQ2Hn7cB1apttsjO71OAWZrOH019JQ4m6C8C6od5SlMH8MM/pBXtGw/Cstghf3W2D72VPID9Qjs7L+sGS+TEJzsI/Wnw4/PkK2yj9wa6uJvIvDDG4L6eaAQDeB04IKyvpdK+z9d5DyHvqZVcD8KoY9PoBZuSjbZj9MFcgzA18u11w6cZz73w80DIEGnRBauMUPE8yIVtGvYDi1xPWE69uRA1W0gjIjzwyo5wZV6Fc3rss46XD0IJnJKV3k8IeEUVlkR/kHWGgI7K9kARfb1V7voWhOpyH7wqH0iacTQEK1BM63YOeX6ABhdWKHCvNJfpn2BWFF+Gnj4IO9bEs6ZchoBEF8PblxXs70EI/UGAd9idSp5613bziRZh3Brnt9uy7jyBHTJKseoepUDYx+lh9adi2SCAgld1XGa84+RMJjWI5ZQsXJQkvHm1I13nfIU37SVvYfGVxcaQ3cHbl7097MSsKQCIc9FBnAmTwNru2TmaHVo+jxboeNHEkEKw3vlgtJWyZ4NzHQYOY+ZyHay7kldPFSuZokUX/rxXu3eadNnGhZS4xQlZzaoqg3fvyBGkaoOmBlfSGnKn+AwpNGIyA8TbZyMDtIXYatWFO3QpqK909yb6cOCuPdyajfIAkVOF0MOnPRzsdlCMg4uYA7xJYbRRpZU+WFuhE2Ct9yW/HRPJHEV9x7ond99k3I7iHDI0hQKAU/zerDM98ae02ib7SoJhxzOnpPEHANolkpGl+Qpny1LY/0RckFx/0YfOBHC7Ke8EH+KKKfl56Y5B5tYxgGhj7/teJDTqBJ3DSo42wua89LlRQAmAObpJnATL2WJ5NEk3WiFVAD8nc0FAv6ejOjqw0hz0M4/T76as3VuCnvN5TIDXAgD
 BnUs2WA2
 pqn7TEM2A50bvaloyRDC7gBSiBpo2aaRjMnxRLJ3ov5vdr4koXBK/VpveC0BM6e/Jof6XpBXIPsEODR+WxoP/eCAfOxsS1mpNddvGk4CbdH4zKHpBLd+FB8Ni6kB5pwZYg+72S8/0oc4KyHT+ypAeik2jkKstfJ6+VasYe+iHuOlPnARL5Safkl+erTtDuryUy6sfpyvqxLqNyWpd0nR8eK+l54gM9XDP/y0SBkeRiAwwXtSf7ct4a+S1aV9SY9oArGAcVxOxBFuseSIn/HamHuUNiTjOzPrXYcbE6B8itfDhqfj0PBm4T84WdjfrbJV+2vbZt62jbBldnLRbl+lvCf86It9jZy5+kFoU/wh2Y+T63ryuFrGzP5IHHoBXvbs3n3f4AGRJnARlbMM2DMXw2XaG9xRGSA8KQTgVv5pk0gKHpAv+wYSJS+F0NwXdVenfkcBd2itUkROxOUBMbrNdws2+mHAXhpiXhw/hQglf8vJzgPc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 09:48:15 +0800 Baoquan He <baoquan.he@linux.dev> wrote:

> > Now Sashiko looks happy, good.
> > 
> > I'm bit less happy because I feel like I'm overcomplicating the fix to
> > optimize things prematurely.
> 
> After fighting with Sashiko for a while, I personally feel that we should
> not follow Sashiko's threats and suggestions completely. We need to find a
> balance between maintainability, readability, and closing every gap to make
> the code bulletproof in theory.

Please yes, it's advisory - don't make undesirable changes just to shut
it up.

> Sometimes, when a scenario is very unlikely
> to happen in practice but closing it would greatly increase code complexity,
> we should have the courage to say no to Sashiko. Personal opinion.

Well.  "unlikely to happen in practice" isn't the threshold nowadays. 
Another question is whether LLM-using bad actors who are using
LLM-crafted code with 16 CPUs for an hour can hit it and cause trouble
when they do so.

