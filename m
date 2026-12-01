Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF59D606A692
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F33B6I04
Received: by kanga.kvack.org (Postfix)
	id 01CC46B05B1; Tue,  1 Dec 2026 05:25:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F366D6B05B2; Tue,  1 Dec 2026 05:25:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4D716B05B3; Tue,  1 Dec 2026 05:25:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B0B6E6B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:25:18 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3BF881C48AF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:25:18 +0000 (UTC)
X-FDA: 85495031916.15.FF470D0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 74BFC16000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:25:16 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F33B6I04;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796120716;
	b=wcxKWs4wvTWxhv1B6dxm1Ef7n5XbbtSbo109qAIzpCyTcDt0j/bDhAJdL/pJWsxeXNOAzm
	H8Aj8IqJVazhrbeIAtkSDu45+Oxr677X+ZaLkrbQoxMtvR6OKidE6/UywxceZjLnbYrSs2
	JC2mmAeIjS+B2CH27FwviIriZvbdnwA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796120716;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aaibx5SNI4QtF1PpvC7o79RAcj5fVBtxVnwowIWDd5w=;
	b=D4xQr6Gex0Icg9lEtX35dK+jDubnreHPV5YJkGGvqiwT5SD8Z2I8/vicFPxfDqjfPAyEUa
	D4VsZRse+Pk0V3wDNjoC1P/N7tyHcueC3pocwRFpeHHlzC940ppm3U4IxWiiYuoozPpIKA
	70YWskg/6QL8Dn85WQOyQq3CMbfpQeM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F33B6I04;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D29186182D;
	Tue,  1 Dec 2026 10:25:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FBA01F008A0;
	Tue,  1 Dec 2026 10:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120715;
	bh=aaibx5SNI4QtF1PpvC7o79RAcj5fVBtxVnwowIWDd5w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=F33B6I04sPo+V6EGY9DY92wBvUF3ypJh7yS7onYr4QT5sIbHCrhXpAPrd13k7eXm2
	 N2dwwAjl2PqKljgfXRKzPOTQ8iAZVBSiZfYrhtUevGslgwBDs5jA3zWP4jSAXg+3Z+
	 PkMN8MaoY5JxX0j0qhpmBNDbgJM36Yxv70phmvHzY1cytLaME7A5WqwLzFaFe9SWpi
	 7y9kpEOzqE2QjJKRnqVdAvFNiZCw0UbdhRez/PzkMLr29IGwKLYcCBHvp96eOcFYFD
	 dz8joERcsK5cANQZPdM7XwzhWlu8AuM6XOD8pNNlRRO5YLqgywn1l6VDFhd6OZC36Q
	 t8XmS9MFVLu6A==
Message-ID: <c4cfeb12-d96c-4e91-b952-e6074d9163bc@kernel.org>
Date: Tue, 1 Dec 2026 11:24:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page() in
 compile-time folded pgtable
To: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>,
 Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski
 <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
 linux-openrisc@vger.kernel.org, stable@vger.kernel.org,
 Sohil Mehta <sohil.mehta@intel.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 74BFC16000D
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: uj8mdkwmt6b4szy6uequqtysscqxigsp
X-HE-Tag: 1796120716-617636
X-HE-Meta: U2FsdGVkX18sWeaal080CeasrDEhqB7XEOXyWvjlonJrQqBXUvDy/GHeAAE+DCy5sH8oyboO16cfVwRZpiW7p5cDAvBABul0toRGoUK+fjVTP0SphqhjW39C+kRA0qPfyGeRhWE6qXKNLr/NVy2rdnrHHaZbH1lhULTYaLWmc3Uvag8aY7O9mXBdjGbbn156TnYzpzhpPsHDhm8MzFj1vgudvBexWdzOKmbWQ01+xDU3g/01SzNHK/rZUGgwmTE+h8QT8GBFInjq3OJIMHhVWQSXnyc9mLEGLMNPrPigFw9oO8K6arLkJp0grHUjtQNOS1/q2IcUuO0LkuUxrTufP8YHPfVFR9JsR+wW9T2oQtLIPYJnjfSNLUu8m+ALAvl0Ee7UpZIgPOY/VqdTydqjORW1FI9lkyyD1piWBwuLf5cxHCfSuKb747l4d74/FPgIYe0OW4dLjxtOHi0WXhrV/DwJzwETzaLddzyKonCs+LEXCcJAkmk1BQaBPDDtxcZv1OIrifQtihvYjvJy2D1E8u2xGTjhW32eyIXSV+BSNXcNhrxwpxkokVrWUNe+zhOYHderHbDFyk4Mxq7BE5z3irmJV4S9W1zmNNaUtHo8aEwqkGzhtLWEgahVUdU9H55qAG2Hp6T7MSsmk8Y9pqKaKdvWp22K+CgXKrj9yYdHF1u8BfKTJpFk0tAaT9ZCfsuu+FlKwTMGdN9vPqL9/q6vhjOaYOUJmJnlgd+qPW8sYHLe40hCK++F7TRCzQw7XK6Eog4+Cv8xU5KaElQIM/vqc4eFVR5xNvdwYdzYl58lpxMjJQJICYUWZ0xfTp4ir6Yq5A20+GY5JN4pfFs5QwNw4umDy5aZthS47lGr4niTAHO1f9kFELHmLXyjSLcpV8LOMuDmTEcAay0TNNQbvdAIvAx6SAjEdr8fyZvI6nhkZY3ej5+f5NfKP0yn89Q2Z9sOl0j5mYdUr2H88tiMvha
 FJJz3FrA
 UiAE2dsG6lZo1860d40gB4+f/anX4anjviamLX1u4xjSOiG5oSDuLSqYd/CAcnmSsjy3MIkWabkz+kniiQjOQGMb1l6GWOBWfgzYuEorhe1YTTfrXdSFI3nThXPG4yfh6BuQ+Z63tmUipYBMU7btRM3d0wc1VSS4/FhZ8SsbBpQg/CnM6PUEUPfEkpNYIXRyg/VitFRIgHtmn4NHDrO5c3hCJsV+IGpOpCwtnb6W3EYph4ku2mbiJHTZifLh4KvZgXDY23sRqKXJu+C8grx5hO/NGQdgMh/4sddzWEH/vcGLoJIVcgMIOCqxKm8M1i2lePyDxESpEvqzjwAWVKpIzlzo2YCanTPHfyzeEfpHXzldVVbnzAbcZZuU347qQHTwMZQ5BXBo+i63n8iAXSI4Bgr3DTGhOGOtRDmKdIytrQvKvImPw185O8MGwNnhTLQQcFPh3PLM9LKjca17E3hJ+cAmZdeB4GciuwlYz+yjLqFJS2NQggKQgpN0MUORD1t3xTttgMsNefykALotcxgWcvsom6A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 18:18, Yeoreum Yun wrote:
> Using ptep_get() and its counterparts in common code is suboptimal on
> kernel configurations with generic compile-time folded page tables.
> By default, ptep_get() and its friends expands to READ_ONCE(),
> forcing the compiler to emit a load even when the value is not used afterwards.

I'll throw this into a topic branch today to get this into -next. I think there
should currently not be any conflicts with stuff in -next.

Let me see ...

I'd appreciate more arch review.

-- 
Cheers,

David

