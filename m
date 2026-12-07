Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE596606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5+VDgzJ
Received: by kanga.kvack.org (Postfix)
	id C402B6B05B5; Mon,  7 Dec 2026 04:13:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C181B6B05B7; Mon,  7 Dec 2026 04:13:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2C846B05B8; Mon,  7 Dec 2026 04:13:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 443EA6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:13:51 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DF7BAA093C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:13:50 +0000 (UTC)
X-FDA: 85516624620.15.60C2FEE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 206D44000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:13:48 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I5+VDgzJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796634829;
	b=2F7IjrPn8EJrfxjiX9+tUkOtSHQzomoQtJDkZINcrRCxNmG6VyQGKtXNoiYyGWW3Fg/bFn
	de/+Vvsqps/gJ5d/HAv9jWc6FwSkNf4u/SVGqiVF2Cfd81hQlBYjQeQYbe5R4++qcx5mQL
	ZX9bUFjxIs/bJ6uD7xLcyPbNUauDiis=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796634829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bcR9JlEglGbDXZjVEtQ1GE2hi1UBwOn8mEOP+o1WxfQ=;
	b=F7o+lGsRIt0ygd5YoX8x7M3uZXJaU7ki51iwpDNCwqerXwivJh7KS19I/cSaJTXhO7Dk0w
	885Otuj9wAkm2idYK0qwBwEupdEX00eh/zQ+6pF982fXc9e4PcQ+YFkPqQr4tcibgUUZq8
	xL7cBCPnFn0HV+8llOo6akMNztm31Sk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I5+VDgzJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9B7BD61EAC;
	Mon,  7 Dec 2026 09:13:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAE411F00A07;
	Mon,  7 Dec 2026 09:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634828;
	bh=bcR9JlEglGbDXZjVEtQ1GE2hi1UBwOn8mEOP+o1WxfQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I5+VDgzJsqpt3S2N/P7bSviQLmbf+EhVFzWwIqCYlGHH8NtfDabUMsLbgHS9zoMU6
	 gMdNAheiL7IggkGLo0FLy9Y3EbAYjkMrYN93x2feNZaeLKtLNZ/OxmGklwPxHQlEyd
	 YULB8zX9Z45nyYzyodg8wVsOMxl9M79ECXr4YRGU4yoBjPGqR050Ab7iJRLpAnwz1i
	 QLSYgzGDbb3GYHZ5sYcODLojUX+SuOM8Mzvrg5lp72DDW7bSg60J1KOmyOhkqsh1uq
	 V/1MXLdZ/aRUUp1zQrytaQl3llqaLoA2Hn8H5olHvA1OrnfFkSw5rKzoOWEAIRWEL6
	 6LebTwPcHYfqA==
Message-ID: <2eaa83f0-0c53-47b5-a215-8769ca0a72f1@kernel.org>
Date: Mon, 7 Dec 2026 10:13:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER
 range_init stubs to inline
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>, linux-mm@kvack.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>
References: <20261207080140.29643-1-alexander.sverdlin@siemens.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261207080140.29643-1-alexander.sverdlin@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 206D44000A
X-Stat-Signature: 3k8c63igkgx9nm4u3smbe91k36ua9zhu
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796634828-55040
X-HE-Meta: U2FsdGVkX1+xJC+JycxRC+72jyzGR783JgkQcBIsqSaOQpTihSKMKbmcw9HtJ6ol8sg9Q76QjlLnvCXXZOeYegEVSPYn8y7HKX7J1g5Is6LTkGGpCrTZc9/66EOJR4MkfkssK02CH7/ff7MXCKqN8FenHUc0lD7xHfhV9XCgt7o1XNr8SG3v0rYVUpxV4hBdPnsmD9ZXxDQuq4q8kVdVx3Z+ponIqNtTbx7xdDNQMBCn2wdEOzF2ZfGPzni7a3wakOu7RqY8w3txY157UUuiJMJ1FuA9FiRMTUn4LK7SAbnRZ9rew34mhisb706gKO6XwIJUmbDoyjRB2bUdX7ZbJNyDrqPgVc1LBMGyoot888GrJoBL+poSEOm1Bhq0DimhIHY0qQUP1wVuSVlA3lHLVqNVfVgsc7+qLI20YPFpHhPPjkMZ3A7FLd7CCdBAKD5x/EeSIxMgBzxQovzGK+8tmcpNCjN4x5oSJBLBKynxS+7PNB6/oT8mwLGsXJ+Mwp+ivlthtJdeHJuxK7rehbZkCCP7BXqPITZ+WlRFE3Yibbf5zGIOud4OMdj/Z2wQwNX3OvbYUnjXhKmlKDn2IwHP7qAFl15buW391G7bEme3vwt9JdUX8LSTw1Ujumz5FTAmv4mF1Q5oX0mpwg1JkqBdC+eXrpsmpNZ0EjVzxOMfUTYqapewIx+wuHw0eidDwi5eNhpHP0LrBFAhkb3qOydf/bysGp9dvGhy8wzmblQ0WO2urwGemcZZ5B8Yly4gdm6maUNnBg+zD37/9DYAaMXHObUpm3Q4lAlkChmJi3x9fhTf2OxaockSt7WoR0py2HG3q5LlBwazykxdbxNREN4Fz9Oe0UXU+MvOx8ZhZ413DPlQU4gtH8IorvNgn7G2vJK1yfp87od3x98P5WYE1w/OGA6UJA26VU0XGJ1Ffq5nyF9XTdfrepmQVmxKj7VVSSL/diNsmnGEPF0F8PTS06y
 c9OzyM2F
 CBjAw06h/DeTg37zJxknWusOe7jzbQIwisZVG5TMDjmLW2NEy03KBWPXY7ZRJjNYCnHdG6oO6ylCxie27T7sFYwKV0Q2STf/VKtEwI5zv/gxDpvD/jl0HhrDd/sioLriJN3VBkAhM+SMIFGK5FgihseSJt1qrL/U1r/Y3TOqUwR2elbdt2iFbJECi3K/wYK6bxXkwJxKHeSAxCnmPs0H1wPKyg5f4zEF2BB+Zg6UIm9hkFBYLENsB44D6Mw7vrKGkhDHmvPO9UxVpVQHCBPjkMOLayJD3E+/L8J3xoeOguJ7+mjQHPevvc2IhLdaHXx54TW3p/29Ub4II3SqwdJI236ih066eJxbDjEQL8fTQHRIgEKK1qDRCBc31gLXhJMMx1WJGuQyM61J+CoMkSm59fEwlnRo/CByKGCwlHmgTMQbmWHiR15ODJFB6MkWChlJ707V7gJDkoYhB8KSoxRJg1z1FjV8JRWxJ7Jy7EjlzIm0MJ9//Ia6CtWLgSy2DGcyOu3ZQYGLwsGwARu5UerxLTg9pPyiSPBfVBVosNpfcyaAUynlxVuf1MV/s3x/9fzVqhi/CbDB2k7DKVH0Ps0ICvHtiFqOff9B6LQaTU5t+IP/fBDE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 09:01, A. Sverdlin wrote:
> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> 
> Without CONFIG_MMU_NOTIFIER, mmu_notifier_range_init() and
> mmu_notifier_range_init_owner() are macros which discard all arguments
> except range, start and end. A local variable which is only passed to
> them is therefore reported as unused, but only in !CONFIG_MMU_NOTIFIER
> builds.
> 
> This already caused build failures in stable kernels (e.g., 6.1.y [1]),
> so prevent more problems like that by avoiding macros here. Turn them
> into static inline functions with the same prototypes as in the
> CONFIG_MMU_NOTIFIER=y case, so that all arguments are consumed and
> type-checked. No change in generated code.
> 
> [1] https://lore.kernel.org/all/20261204131908.1140787-1-alexander.sverdlin@siemens.com/
> 
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

