Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04BD0606A684
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEM40AUm
Received: by kanga.kvack.org (Postfix)
	id 26E9C6B05B8; Tue,  8 Dec 2026 07:36:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 246956B05B9; Tue,  8 Dec 2026 07:36:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 182F96B05BA; Tue,  8 Dec 2026 07:36:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EC3606B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:36:47 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8666F80336
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:36:47 +0000 (UTC)
X-FDA: 85520764854.18.9A6C001
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id E718B40009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:36:45 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mEM40AUm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796733406;
	b=jphS86L33i3A4We3GWdLzEsHgt1uo08ma6KW2GUdO1eh1ckVs9tkNhbV24K4HwOlx3wKzD
	68DA3H6FB68x26tN0k7UElFfsaj5w3SCV5HTPJQoR1MVlgznwaC/4qmfS78kLk7udJJC2q
	UmZ1wL9+ravMbAaPN7QB62xFgZt4dFQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796733406;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cKag641L2Fv3KfHNE24TUGPafJVWE4iKlXghO/lcZZ4=;
	b=Y3ibyXuZpHSeXaklfIy3OGHrLe+HS4QEK+ySE+cUZOoi57NQAySCvZv6k+Uwes29Jm9Oae
	c4nd/GSLY9XqB62QMOa6mMUfWoUGdiQDDaHkZ1MqclrBcFrxzdoZ3aqLxljvyokjJnkkK3
	Saos7flwoCn0JAtpPak776lXSYUebfQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mEM40AUm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C13E600DB;
	Tue,  8 Dec 2026 12:36:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DACC31F0092B;
	Tue,  8 Dec 2026 12:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733404;
	bh=cKag641L2Fv3KfHNE24TUGPafJVWE4iKlXghO/lcZZ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mEM40AUmXy3rt2HIIrWimp6XTLt+dEiaR9RQusbBv6ClBVcW7I4YSSpXyzdECt6fm
	 9l1gzFXuX763ejbpr6l0fl6DLGuawNL1NvRQMOCcyD3v4zAA30AWcJUp4CEcIXjx7/
	 M7K4AWGilQUn7ya0erQrMGyQfRWGqLbhepOy1BQ+al+KuCeGePGyXVWa8bONxgqmsR
	 DfUgabvI+qhjPxvzAGELpyd8KlQRMAaBMz2xsVdtRAcyFyKicm23wFuHyY4lVnb8B2
	 Je1MJQOJj8rFxTiLJ+SMK0j56AUbpbCMnwllHqEvojOtULVFmWsSMAEjeTGms7VImm
	 TpBUEKJjLYMuA==
Date: Tue, 8 Dec 2026 12:36:39 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Ritesh Harjani <ritesh.list@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure
 guests
Message-ID: <axf5yInkmI6oQUt4@gremlin>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com>
 <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com>
 <aw7bdETexi6sYIdb@gremlin>
 <ld60uv4f.ritesh.list@gmail.com>
 <axfylkW0wUOBPu0C@gremlin>
 <jylkufnl.ritesh.list@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <jylkufnl.ritesh.list@gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rwkznwfcup796fwq5119m43ikqs9dz1y
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E718B40009
X-HE-Tag: 1796733405-815253
X-HE-Meta: U2FsdGVkX1/BYbzCHvUPXTbw27eHBxquMqk5M/D5/UaWT/gVDuX3I6Lj1FIQdDLy+ov5HBUwLokA9gczz/zelVYuMGH46HcV5/BS0w+CZ/TWRUGk1fTuGwnoCpXyxoyz4nqA11NXaGWFlDRtvBH9CXeZdBvpqod+w8Xf06stdxPPfi8oo6udn6PYWBXBfszEh44BXhP/X9G+hHD7iZz1trMXLl1X7koagwE4HxFKbHCT3YFUcuc27+gLAwBKlaohMgWKDVJyup7ymmdyItsi1jEVR7uNeo9AiZD+d1t22vjEVejyf5SVgyzlVjBuUyUgv+tPhiz8kynNAE6zN1k9zbsQGHEmXRn4shquvLI9I7vJnInjF4wCj84fzY+9VZNqhoI/cVZlHyXCCa0Owo/bia6R0hHD3GwUdY7FNucQvbDMo1VhvxMbE17is4hXxnpEaJ61vKjtnIqaw1mvzginAfMJf4PrKGBBNiIj81WYvbl2yl43fPmlgoNEEDecn+HJJQU9zPK8t0j3zxug57s2IapKSFJsgi1lg5Zbd6akYKw1p4DzxP2zjUtVEMAO/YI7p48KgZrwyuaYRM57d+3Y75BWDcfTDOuCjbG4abWrfTUQRPJPaD4I61A5KPAyAxuWcH3FNnbgeL/zwXN7zGJ+LKrG50CkkwNqDzuQ52OActwUaH1Yque0vOmNSKEKDKU2NbDM58cL2T/nKL3YaT4V3XGue5YpbW3VPzuLRNOtFvid5R/JHLJtZ+IiMRx9IZ3aHCsoIo/i0JSgfJo6pnb8dOIrrOd3DZlh36A+g9kK4OsUPs6fX/eoLQqDdTs+xOZfCPOOfh3rnsv79U0mgPDDpi8VW6WaySqhDTrUeXWXo3KllCe+BYYa/Oi2CeLDO8dFRzkhhKuaJSC75nhIE0ZMDEBPOJPhyjklBCP8SiQoZelLXZe+jbMBAsnUWy6OdSoDfl7t+t6Uf2WCyix+W6u
 neG5JibY
 Wdwji51M1jlcZL+KGVnc9z9Dy1QxkPU2YxBz8JABCZp9bArCbFvtsUyzk3OEARN1lvEzilEZRi0cP+DUAcyEOk/poZMQUPKynMtIe812gdu/Fa9/2ydB69Jw0cZO3VZfA68quackQIpg1rkuWf1GfBQppCCYkJuZgu+i031tSExG/NfV+K5ofiEDJzuPugdHqzekJO/FeWvk+r3O/fecWPHrNsC5vzMjpuqp8wpWMCjIXGaWOTbz38i4IGcE2tK7xVa86MCsi/zdu/+RUS7df7AnN1ed46pL35SjaKG+b0NZl+Ytv6sFiSt8zgi4D2/mauo6eNe6hbQSuZZjwWtcElvT8xMwAcxkZA0wW8egJdZk/oqo7eJ3JBBEVcsP9wP8jtZm9+ufO4o+BgkTo/Zmryfhac7xV7FPHcFdqnOJNmWOW7dBvdFud6MmkIjJ+xGKP68Ys9kyFwK3ADLtOWYw7qisB+WwnnCeI9rncjqKSRJj4vxqcrfZBLpEayKW8OhF2DLFUlQatWUZC5P/pdQTKrWdYNzn8wmzvcrVJ13E2KHGsmttpLgTgjggNLetpxBUeaz4NR+PnY51hLz5Hipq32nEpx9JEfNw5kjNFRGYk4zjXcOY0jiE5GjWl6Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 05:51:18PM +0530, Ritesh Harjani wrote:
> I think this Patch-2/2 will cause merge conflicts with this change of yours [1].
> Since both are making changes in the same file to the same function.
>
> Since your patch will go via MM tree and this via PPC tree, so I thought
> maybe I can wait for your patch to land in Linus's tree first.
>
> [1]: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/arch/powerpc?id=73ddf791f24945b66114d520a33935548524d111

Ack, OK seems reasonable.

--
Cheers, Lorenzo

