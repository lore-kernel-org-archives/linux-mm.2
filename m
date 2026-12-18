Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A6DA606A684
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 01:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXhLeYTn
Received: by kanga.kvack.org (Postfix)
	id 659A46B0752; Thu, 17 Dec 2026 20:39:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60AF26B0753; Thu, 17 Dec 2026 20:39:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51FA16B0755; Thu, 17 Dec 2026 20:39:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 300916B0752
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:39:44 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 982091C3D05
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:39:43 +0000 (UTC)
X-FDA: 85555397046.12.B929A88
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 0F59D1A0007
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 01:39:41 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dXhLeYTn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797557982;
	b=UUywpPFp911JMzZiatk5d+5uUcKkGyXBVnNV2bMHGe+Qhw2ymMd1fRjQSMhBqDhSsjdN6j
	+Eh4r1P8oKC4x5N87NSaUHUjwbT5UszaMNJ5Mb1cLvRIUI/xNgi+e9PquhXqx9NfVWasCA
	n9otNz06zbpHpbDDvNGedhCbv03c/EU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797557982;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UUdKTf/h0iBFs+B0Gtgv+leTeIAZNeFJHz8QXkdh5q0=;
	b=3VuOFnYm3N6QOdZ5Rj3OkV+ma1Dl1+90V/NwInzukXjUpEHgBgTA8b5Ww69bkcvcKHStXJ
	rNPd7UIdGK/8h9S19kTV5obatvsR5Lcl49uXkVHVCOlISvcVLBBarMGZQElZgNEbLL6jDD
	zarh2dHI92Osm+2aDve7tReGMIM3mTM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dXhLeYTn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42A634179A;
	Fri, 18 Dec 2026 01:39:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C137D1F000D9;
	Fri, 18 Dec 2026 01:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557981;
	bh=UUdKTf/h0iBFs+B0Gtgv+leTeIAZNeFJHz8QXkdh5q0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dXhLeYTnGpvq9O15we0kO8KXSq3wFbe/0fcytn3CLwXNsZyuxFYLwdVa/QDECxm1I
	 kCFH1B+bUGWv21F68i+Xr2dzZ9JmOkTOhwr1M22mDtOubjtw/xi/RVRcSR/YdH44+d
	 rutgwf/L2lPizYYEeGRhikTuyMSTXs2BfBJNaPRa7IXQs53oXW2USaYG5XOQuiyGKm
	 C3HQ6cWeNFxh4Cjp1rfxjMGy/yJd4yLsFYzLTIy3+uJjl4S+HWVN9RuJcAsSLSaXCS
	 yVjLcmyIWws7LoMVbgOKswLKAlFKs7AGPRPkWsva8Z200hKIyCMTbcoa1ge4Aimd1s
	 3qAQZXwPWvyJQ==
From: SJ Park <sj@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	david@kernel.org,
	hao.ge@linux.dev,
	dennis@kernel.org,
	abhishekbapat@google.com,
	souravpanda@google.com,
	tatashin@google.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/percpu: move need_pcpuobj_ext() and clean up obj_exts ifdefs
Date: Thu, 17 Dec 2026 17:39:32 -0800
Message-ID: <20261218013933.181643-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217164853.3671152-2-surenb@google.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0F59D1A0007
X-Stat-Signature: nnfimkix7ktisbew5uci6wxrnkjno7a5
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797557981-65695
X-HE-Meta: U2FsdGVkX1/9meyxACDYnVrx7McZ2PsvlY1Hcf5mx5IvkfAyGPbz5Su7/H+vy6g0j92F7EtHC4Wfd0UtQUO5FTm5xO9iSuhX4QUnP/41gnUh5SM0niKeKlIJyTEA+ZCIL9kIjODeL5U0ZhGhxpMz16BlhN8YAwO/7kACaxDq2CZNUmBUeyEPPwLVCrKGLVJQzJqz1t4zkdSQHi5hxhGKt03NfP3gWaVEAgz41gxwj44xvWkKdoHxQDTqa1nUvvmRaP8IzEOJWwRY6FRhVN1tmXTQedhOmBh0EFKmzOxCS5YZPWgFhGUs+TRvN0fbvgQnIGwu45hUB4DDOYAVa8jU0xMQIZfxzj6BPBuQV7g6K6FiIyhD3KbRK6N84fH0whCHrfGWfLgwhLPdsREWNXnhbTAUx6jzbmwwjcTJHW47LehT7b5hxwm3EN3qO4Gi1vlJrL0o0ELoJGTcxY1W+XhvkBghu7UTYkvR1i3EEeoOwHo6z5EPb2bSI+IhwJlL0lEoy5nQdMkhywEcpqIT8JqGldR/PQVgAdJWJ28XQV8O+t2q8AQFHhHklB3Bf9Oar3PX+IpvvexAPblVmocAwsd/aKLdrfuKeI8bFWaySwKuN+vhM4dr8lfLeFDoiNjH0AbllE7i/m0OcoeNNuATOlnzhiXv5fBQ532d8sQRknrpViDzSOKpq9AAeBWUp5NqHSe0oH74dPfwn24QsdyxWPSOxlW25tcg2LE1XR0byLWvQlJo6XIRNMPUVPNeAh+ryTe+cjbistfCDJz5H7pyUWp+cVDBrtPzz5m68UEy/QIjT8clsNUN1mLZRhXLmS3gX/Ac0T488Lp0RzzgvZzMnRKVUX0FHndb/mem6DdBKLFXsSMU3P4a5tpo9IyyTz3LipDXICJcebBsvItrcWSQqJsIZJDmECCAsQROXLN2/wIwm+etBusLp+uUJdiCqUyilKcPnamsAFGHokNCR81pRNB
 1MzPiRmJ
 GnxPidde9bwRRVDIy3JJr5GgwaGeNbHMHO9aOxZv9dCRXounoXF9XK6VW3606p7RM0N17AFpdqouDHNDG8rCDosG7d7ykrgcIdmo0U6fve+A50+ujMm627+yPS0juxNX3hGGb0Ku3Sqj6lvvOktRLGATXOfr6gGHY9KYbbLaWX/0m0gHZzEGRu3++mC6LdrwWnZf6saGKunTsJT9CeITF/0X6Yc2MIsIY+rEjD+rY3k/nRS7Fdx4EEk+eS5m4qqqzZBxwgtjqlFd+KGq8uY1fvY41Xo8R2HXDDaEXh2b45rrxrhtk2S7opDKZApw7cjoC3yI0BLrRaJIvxBYlk/NZP84qNagh30omgRz8RqqVBEw6yf1FG7R4eR2zgRGBD+yp/NQOQqE3sYkzBTr6orCjBh2bKjA7ZLGvL13OlYb0UF4K9uRGGX3EzrlSXPBJEb0toSbXuZZnYv/gYIjqKMSRliHoBRIS4teMmTKBxAuY2a3PEa9cD6k2QD4ikepXrvzVW4pnuIk75SsxlwZPjUILV0iXOA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 08:48:52 -0800 Suren Baghdasaryan <surenb@google.com> wrote:

> need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
> there from mm/percpu-internal.h.
> 
> While at it, wrap obj_exts initialization, allocation and freeing into
> helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
> pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().
> 
> No functional change intended.

Looks good to me.

> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

