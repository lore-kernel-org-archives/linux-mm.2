Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94B9C606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 00:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRv9VBDK
Received: by kanga.kvack.org (Postfix)
	id 6B5286B05B0; Mon, 21 Dec 2026 19:41:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 665F56B05B1; Mon, 21 Dec 2026 19:41:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57BCC6B05B2; Mon, 21 Dec 2026 19:41:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E40606B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:41:20 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6236C121560
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:41:20 +0000 (UTC)
X-FDA: 85569765120.02.15D25A4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id C50A340011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:41:17 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jRv9VBDK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797900077;
	b=31gbnb/KI4B6m3oESikzhvoU84X6VW6i7UhGhXbaKj1fKs6Gf4S+tHo2tsC/I6VZKW/9i4
	cG4kUEiquiEONmaRqn5fjCNLUqG77Kg3vF85z84/aYQUAO6Pt33vlJrPv6/4qtlLWr445J
	F5ohaV/T+ZzMYl9BjM6k+Cu2H+tvt84=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797900077;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TlWh6VZQ1eYi84kOhHWsgaNU5W+On54BjF3k9RQWFJs=;
	b=04nVDJtSCSQRaC6u+lIv0WppElVcgeXarFNmT301K1IpYOP2/wLCyvkAdhP3frjRoTOyqG
	HH51Quk7WdfLFwokRS1fWImqOuTqEu7UqjJFhYFwO0mb7nxooRE3mR5rGZpTWQQDGF5zBp
	OJKdb/o5aL6EH9g844RYrULN2fEHYXE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jRv9VBDK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 091F341414;
	Tue, 22 Dec 2026 00:41:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D97A1F000D9;
	Tue, 22 Dec 2026 00:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900076;
	bh=TlWh6VZQ1eYi84kOhHWsgaNU5W+On54BjF3k9RQWFJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jRv9VBDKkY98z/Mm1ml2V65Va94qVVAJNKho/dUEeIVW+SwilW0qLBkQpZBa245l6
	 MGx7fOA766WxoCJSPTMZZ3i0r3ik+0UlSl4bHfKHxqqi3leQ7T/TcWWwkfFAu3T3Eb
	 vlGJmXgYlDBg2WOLHRzksFq9vy9g48fmRg7INvp1p9zlVOw2Hv/6Fp8kTNkjr6Tpvr
	 GoOqJ+HByU7hqdHiFNQ46jcdoYR4kmtUuVPjZSxcHZ0TYRLteW2hSzVSBqAdOIM/K4
	 1WEsvsT4ld4UGGfhichAWHmEwcFEoFkrh7cPEjR0cu3h2m60kPpG7L4yzNRStZLE2z
	 N2xlOgGOzcibA==
From: SJ Park <sj@kernel.org>
To: Zenghui Yu <zenghui.yu@linux.dev>
Cc: SJ Park <sj@kernel.org>,
	linux-kselftest@vger.kernel.org,
	shuah@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	surenb@google.com,
	hao.ge@linux.dev,
	abhishekbapat@google.com,
	brauner@kernel.org,
	aniketgattani@google.com,
	peterz@infradead.org,
	thehajime@gmail.com
Subject: Re: [PATCH] selftests: Add missing generated files to .gitignore
Date: Mon, 21 Dec 2026 16:40:54 -0800
Message-ID: <20261222004054.159854-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261108072735.36842-1-zenghui.yu@linux.dev>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C50A340011
X-Stat-Signature: u9kuwc8eiqoigu43zh8nb8cdu3xdrawa
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797900077-781849
X-HE-Meta: U2FsdGVkX19+lReOuW/ZE1f4EDrz7s13+jKPBMhSCc6ZauiC6w8vF+1CnWbTiMzd0UFIah4KkMkjGa+3Ihe/Q1lRwCgkImoA4Dn8kTgQOZvaEXfcj73fFPLquPX3oo0IOsbUaHAe2aqnCcr1Bbdff3XKVm6vfEbzICg1F9McFfLo7H9kCU/QcEbBXB/caYEcYeyOb1JOTV1l0y+71lXv3h4szrlrvbxaaNytoCpJXKMrRUvieRexTNN2PLGW+W1btgI4rxpOo63Cxkg2X2m+NyvHB0H1sJag1FJwXsCv/cDDM4fo6FtMm2uVc2cdpJsINm7+qXpRFb/yYH8+TkE8mG4oUBSVbYeRIun+j5EidB4tRVtYm8fV4Y6mcxP1PVz5fdk5CQiPFeXodBi7Kz3PZ555AFUsEKprOzdjVwKFuO/oSJP3lkCxgxr0D6kgc8kvsccsWutSFFaPQQL6ZcDIN3cL/jXVcIO35tg2drAbmihZ52gGVbd/NpCcCC0r6dL87Q1f0bKEpW7p7rKGPbrw/MMHiW11AigsESn6NxmQTpeQiBIGV5DybMMmJZMb8yHIdNF4gRg3Xh65TTNcZiKWJ+IpA+RM4SVMQ0TcFyInAM1IrLcZ1BnGmE7Wz+0R7/r3XFwRgJ6zm3K6VPjvoM2rJAhBvICxy8zE4fn++m9/T/qsdScz2eEVQOVb/kCt6PUoeFulgcpyf5Yij/ZGN7+lo1cQ2KOhAR30phEw8dziHTHkWFJEZBZQJspz8fya3ykWbM0kSGDvDB0IYMaVesSTd2GiI/Srqs/6eGtG3A39kPO94vISRD7NdorCcwr4GlNjt0FOP9juONhYHv1uFKSOP8DF8Tgg9WNcrvYecZPliRpal9ZEJf8weKudD6vM2Smu6v4N4qY8rRxdDREsBg8ACQRC+Wr2R71qZy0S5SWb9E7rqGtEhW1Ajhc9fz92tPDhz0sNxTeDIYzp941xWhC
 8j7R4hFk
 4lKIyBZE30QA/yo+4KLL9Y80bHmLwACJ3tTfakM3G+nhzAc4RWf6okvFDHcJn8J08R5ULETWGD2QB+jg8nlDbG33i4JIdIovluiTh/JG9hOpBqAJM8TAO7M3Z6Wi3DJoWwa0nq7Bpyi9R3uZXhd9MSImjEoNfOY/7xD5aBkE/5UE/28y1kCf4V8hlVeFK84bDVLNfUnyvAwA7+UYaYMJ49KCA4uh4U8BDyDy1LWxDpXj/3QA72QhcscuJ1HDPiCYKuP2bloLMrSxqkxr+dSpSoYx7BdUbmJ/CHKi8Hrk0mCPifKAb2z2HgWYN21dCEKOMVFZ62u7Hih34rsPK9a/Ki1tyaQThrIs25w4jMHxjM5P30ql3zYJjq09RajoCVn3IRRVxAYsulhKT3QipJv6/3JKYo142q3agI+VFTsvI4nhpYCotjBNxBneEU93vRcRnXakFCLFDvdgpp1dLLnaEhJ9kgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun,  8 Nov 2026 15:27:35 +0800 Zenghui Yu <zenghui.yu@linux.dev> wrote:

> Add .gitignore entries for test binaries that are generated during
> a build but leave git status dirty, and add the missing .gitignore
> files for the alloc_tag and nommu directories.

The sentence seems unnecessarily long, but I don't really mind.

Looks good to me.

> 
> Signed-off-by: Zenghui Yu <zenghui.yu@linux.dev>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

