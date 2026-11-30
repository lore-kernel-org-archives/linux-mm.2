Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65F96606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 22:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeR54SRP
Received: by kanga.kvack.org (Postfix)
	id 5D2076B05B4; Mon, 30 Nov 2026 17:25:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 582546B05B5; Mon, 30 Nov 2026 17:25:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44A016B05B6; Mon, 30 Nov 2026 17:25:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 023C36B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:25:31 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6A478A8B17
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:25:31 +0000 (UTC)
X-FDA: 85493218062.21.4A6F7A2
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf29.hostedemail.com (Postfix) with ESMTP id 716D7120003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:25:29 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xeR54SRP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796077529;
	b=e5A6aybr0DqYBt/8ea1fh7MHeZAra9B9+1vHK9Au11kyl1z5YAae2akG5Q/eD57UkRmdUv
	/bpOVkQbhpbWpxcBBpO2xaHfuI51agCEMjGHOHFvAmU4pylP0jS/4z01FIgk+H3EA+8j+K
	UPvya+cu19klK6P+ep+Lvfj9japzf0g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796077529;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mi140XFqTMo30Y9k8INQzeOJfIliSu+CW5LSpEJhApI=;
	b=6tlbqtbUE2+Tq/DECwciN/kULs/y98mlnaD73BW/ga+K7oEXyDxvyg9u6eCmYGHiC5qQET
	EP9Ko3Rqq0gHKMMRxeW47LZDAxNLUojI1I10wP3dU+D66kS3nkIpaYl8Tk7wJ+tAnBxhKr
	qBImRLh0NQiKkfMrE61AUEb46YuNa3g=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xeR54SRP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.45 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3edaso7582708f8f.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077528; x=1796682328; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mi140XFqTMo30Y9k8INQzeOJfIliSu+CW5LSpEJhApI=;
        b=xeR54SRP9CUnc5a00W8xQBUHv/ijWxjj3QpYGFnKNy4Ac8eQ2zY4RuRmobBH8OSg4o
         KbrZAoqoSRGPZ601Y63VNqdYpyGhv5fwsD5lklejsnZTm16DlsWnzt47bSsANIOnswJz
         admf9dw6Ut9cdFE4aWFHbUD/MMqFqWMGjpnBKDi0GjdbLYKLS0LJ7FAplHDreUY+h1Oi
         GvkoTJWsuGnaRidE6uiZhIIIYADvTVGjRgTZIH65bYkthuhA7Rphe+lfZhY0XXNd+pIZ
         wTHHJKw0Quje4foaYL8261hOMJTv69SEIN9nOvZxRH+EVET/UEiIfXPaShTjXi5m9uPH
         0w1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077528; x=1796682328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mi140XFqTMo30Y9k8INQzeOJfIliSu+CW5LSpEJhApI=;
        b=GGuF7gicjzXmhyWX9NqZHAL8RSbcgDN8X/AVxWJBvwmbGMVnESjy/4vd540FW6V0av
         jWHxX5sElrAc8Ewixi75ZRDD8qUHvfoNlgcIRV8bESqjvaBoRPSQjCHmzxvdQfZIKv5/
         C4MrnCxeErlUMoeOOBHwIw82jc1qSdv5bx1KkevRu3kQFhj4Igff1jzt8SiUMiyWSF6C
         oDBiBOwE7K8kTdzrvhvHLF++rCcAtQl62/fTpS9IceB28xGQvtVWCx8CpzVYxFU7JMBI
         kFVfC26uc4c07VpIH6W8UsYNtGqAJJnQ7A5CxkBZabB4z2I2VVgC17WAFUBS95yrkzji
         7PEQ==
X-Forwarded-Encrypted: i=1; AL+hErF0Olnm/fipyeOmQ2WrimLGGLmtm065c1FfNVujyK9iQhzLpFNghwFqIMjS9sBsh7pUM3d0fJvXxw==@kvack.org
X-Gm-Message-State: APuU4Z9MLTX2yliqACShV1+gCnoLGCwgFC1qNDwd1gzPI9T0/LKot1Om
	gVYy/LOKNazPaZoyaIXsY/kUNHozpPl9UvpsGicSddtPEKBlO2vB341h
X-Gm-Gg: AZFdTZfg2+EbPWsaCYGS6LqZowF4nF/N8zUaNPKb99uPFSyGG0sDnFrgeoR5amI+obp
	atGQME5da5wRyG9e8czp9dVOMMJz0FvN/jqUX5nDHvAC0Yk3d10tSmTEbTMI4cRHftMMFjab1x0
	DSTCZJwOH9UKIbyy20DzMNvI5yETf6pCcCf6zg9yDfXMpmKSPHSI5o0E+ggEy0BgUwp3mLDqlIn
	DM0xb19DtkeCOM2ueXnTBzeqi/wTa0R5eV3GNdz2elHbEF+aKbjjs5c46TOlwIIiG38y8srub2d
	F3f1vrgo96CG0355ekrLvmdapOGQD/p4qCub3/abH72+JsLqYBXwguZQHGxYAzTcVmJz1mJ0abF
	pSwe6zNFWF9b+x9JfKs+5z8OqKYI9n7kc1qUOnCTYX4H9VOuIO6VksAAJRE0WXHQSMHP/Mj50dx
	Dy1OlPaM/dvq+u+j84nKY6gTyRkT+q33Tl6cNcPyf8llFQRJybF7o6arnMM8C+9TbLVOU7i+1sN
	pfFwTRN8NtgZ971rsKLe2cSjTcHhBC81gcUNV9DVB4Bj0ibEyMxu5Ao8GZ8yW7rxBOtLPsk7jR3
	GD4hZlQXIyyp6wIB1wOcn7OogCKIMGhYwdxgavsl6zGt6SKnh3CkNFXM
X-Received: by 2002:a05:6000:2211:b0:493:72f7:1d5b with SMTP id ffacd0b85a97d-4aa5b235116mr74870747f8f.29.1796077528115;
        Mon, 30 Nov 2026 14:25:28 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm69314642f8f.8.2026.11.30.14.25.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:25:27 -0800 (PST)
Message-ID: <f3b4d402-be12-4a75-8f9d-196356736cd7@gmail.com>
Date: Mon, 30 Nov 2026 23:25:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] mm/memory: don't allocate in finish_fault() with
 the folio locked
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Kiryl Shutsemau <kas@kernel.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>,
 Song Liu <songliubraving@fb.com>, linux-fsdevel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-4-azpijr@gmail.com> <aw3Cg8PSkVACPejT@gremlin>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <aw3Cg8PSkVACPejT@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: gjnuxu3npi4pp3ghuwp17yn67zjwuqmr
X-Rspamd-Queue-Id: 716D7120003
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796077529-436901
X-HE-Meta: U2FsdGVkX1/iC07Ez+JQKZqQ5PtJ3PW9IEUPCYUs4bTCYBhBOe5CQD8CQrYl3WlssjVnJAu1Rr72/oE8SawTYmI9SCIcW3LRpE/k6WBjlfcnjGT+/7uV/oBMpfOSEQviZfyVPdoXCekQ2J8eic4593gd2yMQQECkN/cz4Vlojk3DR3lf/z9T1/g0ir3eCyIOVgksAisCgC6xUTweyJM0pJ1C/08ucX6jMaeVPNR3KJOR/wMJzjjbCvw4urSJShcESe7NUF/kpsuxeWUnTFXBv7wt1kCddNoJYeEpXGcvYznTtFoYJIA6V2yn7tsuFz4hnNANyqCjG9rA0HidiE8Uj3xJ2n4egRD5XcnrbX6r5YS5D6h2cXJlpSVQMVMVHfMYqGPQeF0sZB1lY6v27SGjnXmlx0L71PXEH8RPmW8hAU6fSpbKFKyy2b9XfS46OG+F4nxa1papoG5F39t8Ww1BqdrzsFtiiy9ikeAipKAsckdcxTxUMkQs/9p0UTZoR0/PQaMijxCEhL+9i+Tdh9qgYgZL2vTD84WXSssis64oFdAbypxZUT5U0qvJaR6sOJFtEwKjSwnVDexUZ+rsA/6plgu7XSas/No4TR9fWVXGRwGpBuKN5WQPA1ViUhrPDTRzBrPNEWqxn7OBCac6eu2LP8o9js3t7umR2zFMNjsvefUR6gV1M2iWyndjyuQmU6Zg3CD48loWj8+1Nu933U9SuOwojXrThtTXYEW35dSIyCwJCT6CtjKOjR9WnRzSViPPF5xGwznHa+FLiumjchejSG6HRlG6uW4wzaL2ts7UfZsXvCJXwkFEOpmE85d4QinrCUZuhWEQeJA6zZNcrxtuK3vEBwWQ573GTeFDwcRhRc+AG8z1b5JjIFnlo54ZqLMtIr+xWwy1zuGrs3v/Y9dwtuO9c0e1VLsqjcQEHvVnp5sfeyRTfLh0LTcPAbjjrl8kIc2wk8A+csEjsd1592C
 CU3lUXUq
 tRiFJLsp6HGxlMzauMRaUbTlUVeEsJHET4K2xtTlKqSIp2Qx5p7OeDkOVU3BZXrR+PwO9kxn7wp0CZD5w66+1AM1S3jWMAUTsRmH2FzxhLKPv6+HyAPdtz2drpvdAgy6cBRTDcv1P/z71PSGVtVZX3AiDL6oMWlfJCHfYwkNHF9smZynAFjWvsQHnqJzRQPLFqEucf/90NrITRMEr8LRNnGsM8AfqX7GiPz3RWJnjRLbIcJ5D3+a6mEuhSMWgjvegbYCl2LJD3EUozV8P8RByWni1vAWx9kNpMXHGjQ4wWX2Xx93dmZfRFJntzrOogaoIwXHYOaSzsFkbCOwSyYUlD7gVi5LrV1tt83jvcftkJJz/p1Eeoo0AdjQUx+FGkuK9H+bFrtP6eWY9PzcajJZt3igQInYetPr9i3ffYyE6s0XKszI2S5yZfzc8WOwcpMCV9Ly9eXbtIBaTXu8jUOLLaxLvmJZVrZ3xTqVWu2/FHWlZ4RUNBCGC+BABFM7qPs83NL2PuezUKdC93RH59tl9r5DwoPznlTX8VNcyPJqAKMrriqLkYa5Zjys4KUNKFsfWWptLJFcJzG0PvkjbbOmcjx6xGptyD+SkVXVaqzJXmw64oub1jsUOTCHrRsQ+K2i5JJJ89KkMvzHoXbQM/6tg0hO6bR50yKYZmhvjgESPPAJOEuJIGTUL8b0gBP7FLjzosHnxbjrC+jWWuYg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 7:52 PM, Lorenzo Stoakes (ARM) wrote:
>> If the folio can't be mapped with a PMD, return VM_FAULT_NOPAGE instead,
>> as we already do when pte_offset_map_lock() fails. The retried fault
>> preallocates the page table before locking the folio.
> 
> Is that safe from this race, or does it just mean you could go on a
> VM_FAULT_NOPAGE loop again? Maybe worth mentioning?

yes, the retry preallocates, so it only loops if the table gets
retracted again every time... I'll mention it in v3.

> It feels like the pre-faulting mechanism is now a sort of best-effort thing
> since it can't now correctly detect if it's necessary or not. Maybe worth a
> comment at the point of pre-allocation saying that?

sure, will add one in v3.

-- 
cheers,
jose a. p-a

