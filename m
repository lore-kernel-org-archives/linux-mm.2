Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6A1A606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aewbzkba
Received: by kanga.kvack.org (Postfix)
	id 06CA06B05C4; Wed,  9 Dec 2026 04:24:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 043F16B05C5; Wed,  9 Dec 2026 04:24:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E75B66B05C6; Wed,  9 Dec 2026 04:24:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 84F1F6B05C4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:24:52 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0BF12A034B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:24:52 +0000 (UTC)
X-FDA: 85523910024.03.3A6C8E1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 5296B16000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:24:50 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Aewbzkba;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808290;
	b=mt5xMHVtSXBSS8hbeZEaaoZ1LZHELltqWrNa8YkYGxprDqZl9h3XtJgGElzTJ8Rp/qe6Oe
	b41IUxIdGkeaPuSU+ji9zFnKiLGAI3U0S8hvZAFqQ2FomZPxUnECymJKbHxv9fZd1y3N89
	LJw1uRFxVroNeBVZXGyebNLzt/hdLTE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808290;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9wneIn9P8UttJyZmIPBVFfhGkKGz/4wb2WeAUzDBoB8=;
	b=F3XQu/jXADFMCzg9r+uDqcu7VLw+3wP4XUrZhdPXcpuBffwfjwMSVv3hgK1D9LvvfMkSUT
	WMPlNpl4U4mg5IRm4vqIiT3xX9kDiVFB+iltuzZm7T+c39cwsUVgEiD83jlPogDYOBvGxM
	kHoXs5vrwY8f9lm31IUvo2AWvQ0KwxE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Aewbzkba;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF1F9612F5;
	Wed,  9 Dec 2026 09:24:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE7BC1F00936;
	Wed,  9 Dec 2026 09:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808289;
	bh=9wneIn9P8UttJyZmIPBVFfhGkKGz/4wb2WeAUzDBoB8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Aewbzkba2a2cMTwr9Cchms4FFoJTot4bn8YIDGOlYpBz5VlFDsiyEHht6IMeXmgB5
	 M3qQcXbpU1CjYgpp9OO5efrc2yVYoO31Hlt25UikFFhiUR+40EJ1Kgx5dWIiL3y1RM
	 iBrNdI4P5kKcbS6CPHsUSz4konoj8EoPOn1zFcgI5ZU9IMaUf8hEmjmYKlMxh0Zec1
	 csWNtD8sLVZqIO083kActUYUvRu8UCrnbSga5UR9lCEmSdsI0G3Y5EmBm/gcW+j0w3
	 9WnbI0BrqMnwWIE+B47SAvHDcKUqz+ESPdG4YEKfAmKtMGmQWhaMEizr3wK4EvWjY3
	 vykSCE6AIssAA==
Message-ID: <167fcbcb-6e88-4aff-9b10-02f25417de7e@kernel.org>
Date: Wed, 9 Dec 2026 10:24:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm: Don't over-/underflow lazy mmu mode counters
To: Juergen Gross <jgross@suse.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org
Cc: m.v.b@runbox.com, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>
References: <20261208090342.2546852-1-jgross@suse.com>
 <20261208090342.2546852-3-jgross@suse.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261208090342.2546852-3-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 5296B16000E
X-Rspamd-Server: rspam03
X-Stat-Signature: wptoe1wmur5q8p4bbensy1d44ykrio3g
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796808290-501812
X-HE-Meta: U2FsdGVkX184I9mIEpZ4qu4NJriEOnxskeLj0hSjrLw6NJEDdb3RQeMsGnDDCnLABOMgMRvoDRcvHmlbKrNLMHHL/QyEEFCl6Q97jSRlLH1oHyTdlhs6zaWFAOEvuh8mIkwuCXFLGZeuUU8fvIpktd4wQ/hfyvUdop50j5Metvu/khhRbdAVeLPXLN+JkbUTkg4h3bI30/8xKizHM2aRkjPM0BQ2jzkeIdg7cxVTa69OeBlC3CaKSzevwksrVprl044f2AmUBfq/C6I6AsStVQGZdMvdDBSusavtaH10xJdXpngueRaLzzejLuM+BZCF4bo3cQpfZ7xKMqD6/klMMXK3CZ3o8whZIKY6gsH6Cms017lOfTrZA2oUV66hRpZwsa1FzsE8dDWM2ay2etwUtNM2LmcQCx1OOCOtZd5F/fc8xU4HqJ5ng0VoZTg00Sfzf/6NG1QGG1xSXPUdrsWXanYuNj5grmgnlbxTlw4UpKncYurcyvfUxKLDhtJRIB8uhT3iE9Bz8xfu6lbVi2Awa5SbehClslLCbMKal4NLlFAX/gC+V2dm5sB4Ru6y2t24gUxB+TK1EkbY12cQOl+X6SBlKJzioOlyQLGkfNRaut0tj1yuTvRRTFeuSYJ4oJsHaojfHA3TkSq/q+Kdj6p62jTkj5YFAh+OqMjnvz6PIbMEUKP9S23mISgOyhcSLuyLE1jfjLPkVcbdwqeF8F051TZqyQVWuWzjc4CYL3ve9rUVAI/X4wfL1WELgdb12SAq1wg/8qaf6jQIy5au1pokG3+2+NagUb/3hMeZd7qfr0nnexpp7nTVG15dvqkercPtADGubWD2bOMTN6IUJNVscB1L4hEIoE+fNNZ9wx8tLBVHlc+tciNtOnkAe7RKx9fV0+P+dFwJZkYPmk5fmgnEc48gc0PwvD/PT4M8Oz0mhmn31gwgHTCkPvXJhlQ/CDutzaGch/BVtazb4q8TVBu
 0foG17Kp
 n6IF7KQDYTbttvlVIT/NBXX5BYTdz2WqeGjaYdUuTLd4J/f4HENzN1kJTUh/b9WWI6qUuQc9xxmYu8T7lRnOgqXmepXDDzuqqffyynJww+9j3TP4RBTcgyl+fa9HaXuekb92KB8YzUQ/esdDkCgGkHj7FPEuxk1OKfMXVnlR2P9yvpvunCndUmBXxKHyGCmNoFYJi5r0dE6I4xYRzuDJjocFvMIL7s/j6ctTSbR75qCl0DQxAJyPDWUcAnwROL5ij0Twgos5Yt88jmEkQgpvXTvWR+y/H2o4mN/fibKCyCwut3ZuaYtpVSc54H/duKWd2xis0fYC8vZCNxYMAQLgBCsLhaCAfp2emZ0d4+T8XLf50E1iCPm+Cf0PGgvgwsOQqELF2W+odgdzxDAsOqPJ3t3XAF9zgCNvrYD4ZUrXPAUcu99Dyn04mtivyxJCKCjjtNRiIjXQoLRbVFG2UTu/USM1XNZlsAOxnQpjN1jxPkt8MfcOXkVeeB7dVvH14WrR2/t1yTMeb2Zc1UD0/p8Qf7oUwRA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 10:03, Juergen Gross wrote:
> Avoid an over- or underflow of a lazy mmu mode counter (enable_count
> or pause_count).

Something is already fundamentally flawed once we reach that scenario. Why
should we bother about clamping and then only doing a VM_WARN?

-- 
Cheers,

David

