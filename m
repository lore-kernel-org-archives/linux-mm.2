Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66939606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ha2wUf2F
Received: by kanga.kvack.org (Postfix)
	id 70DAA6B05B0; Sat, 28 Nov 2026 18:45:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BE836B05B1; Sat, 28 Nov 2026 18:45:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D4756B05B4; Sat, 28 Nov 2026 18:45:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 37DFB6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:45:48 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BC4F9A8447
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:45:47 +0000 (UTC)
X-FDA: 85486162734.05.18726A3
Received: from mta0.migadu.com (out-77.mta0.migadu.com [91.218.175.77])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8D9D7140005
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:45:45 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ha2wUf2F;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.77 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795909546;
	b=QGW301S7ji+KqLiNSKLjgn7umEonp/44clHaYL4ZLosy2MGNR8MAYq+bQuUU0BXMFBdQln
	SwyMCQQZr7ti2ZpCtI+WnjThGoTYr0WB+FDNkGbik5InDYKWQavB7+cESJ6tSoY3S7EHcu
	TSgRYXeQwSzizRIj+PS2PciO2iwov44=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795909546;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KqMChXX0afifKnDmMYIoSWjgn/FfOFDUPNwZASXyklE=;
	b=ITPNfVNQVuNSqg+ECR4tysiG8vUFkmJrKH73YTxscwIpl8eq48uh/Vxoh7PM/t/ab1thLU
	2nuBLSpX1QG4MhzQFnnja+6/y1aHzZyDtsevmRUDMEO420bVD/fKcIOMWSIstY/02PzrKH
	agC+eFVGpmagO+6UV/pD9Ueq6QQ7tXc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ha2wUf2F;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.77 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=evUIFWoWb/8hwxJ4Zvnu/VLLju1lQr6pMUa4D02e/lo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909543; v=1; x=1796514343;
 b=ha2wUf2Ft1ZbQ24BCWuriqrtn9n4yOpq7M7DY8s8nqQFwM+vGcj1eKNgbldrIaw59f1J8adH
 lDNjP/6eB2b9Cmw0/hSDvtxsCWEalfGEQ/EWsfYblMUWvc6cBgc75HIUOGOaQ5r8TiWF5KQpri+
 OkX4YKqMui3GvNLN+Lp8Uw78=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 081f3a0d992fc730;
	Sat, 28 Nov 2026 23:45:42 +0000
X-Mizu-Trace-ID: 081f3a0d992fc730
X-Migadu-Flow: FLOW_OUT
Message-ID: <cf79bbbd-12c3-4e42-bf08-daaee2616071@linux.dev>
Date: Sun, 29 Nov 2026 07:45:39 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 25/27] Docs/mm/damon/design: update for user report
 support
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>, damon@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-26-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-26-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3k1g7qww7a64pt8sj6k1oxd4mmxwpa97
X-Rspamd-Queue-Id: 8D9D7140005
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795909545-51102
X-HE-Meta: U2FsdGVkX18NIA+odA3ZMVZj4ftjqizDdADJGZCLEorNplLpv1s54HDGZmD+dlm2SC97CU0LJNWJhRsPl2LiXu03Nt4Tbt/g6Mheilx3uViPTz74Yyvo26IN7t1hHN2egzdQEqGdFDCfWbs/uj9KFOZapA17rfpOkPSKVuK2U9pX3QR0Eu0Q7/pUDRvM/An05p+tuIzJQJFveyRvms5U0wiufSM49iWkDxGC20YyLNAei3Lssh5DADyaY5tew9bGshUEKC+l08Q5fSyGqGiLLVE9DLNs14J1xcyWsScy/CRnsBULKTouIjAkUlnIPWPF44Va8tehdnMbMBFs+ZYMz2IadOE6kKLJZ9H3GYgnM+Fv/rx32dRnPbwr5GDwgv6fZO0GODco6myryPZUMUVMeKGWZkPYsFc+zXf+p0/dVbr0q4r5lE8OKuvYMZcXDEeaMIVJgvIMHMp9Zu9CxzDb6/GEl4anne0pLRFIjOR05SLKW27lfz5e5MX92BjB//oHLp1xYheefYFdt5gtx1KvUgCZgg1peCRO3r2GpSmJ7EKheQ8OdMcamI96kdpow+JWj8Q6NqrSB4C+glyAD9wkK2ZpqQog/Q4RdEYYlOggt5D1ime/Y4InfVzlT/wPEwibj2DHMofIuYXKOGChsR/486wK+O7Oblm1MPuvhNQg4CetPVbEdVTU0xJf5eyP1rPlkdeMVOZ/2qHdIUvkd65TP1dD9Rw2ZzPk+S/ECOG0b7DbjJA/2lcU6IaHHWk4oGJIi+RCHy1oqHqAAYegMXd0/7eVZl+CSL8egh5B9EKVjWzN5RD725WTxzwSfW9Z6dA2qiscm21wK4TObM1RIbjgzkxtLTc2xKGmzF4cSbilWtkFe3ko626E3Srx9zxoc1GrjQVZK8tOKl7SPHu9q5HTd/0OOc55EYThjHz1zCPPzxuoYghYyxzzEdZMwXiBhcqz/UcBJgebtmo8KnmtWhd
 UDXb4Z7G
 36UIAZUp0J4Ho7d/5FI0z6Sivk8zfIKdp/W/hcVl6GpSS/T5ouY/1K029oUUSbnnqaLSR5DBWYvJKUre0dm+j/ar60TjKoozMOHBqWOj/jkSU3Nu2H5mv1/CU96JYaMwjv8pskJiv2VP6+LA/5g/dBQ3Tj17VHbVyEaxaSpJK7QNAHJBggygZrEobtrF0H8quPkBwYcsziqIgKjwFwmAvHXh7BjfqErD/h03fTBJzcORa3OPU/lpZnkPj2EMCaIYzcxOU1bOwtA+Jxko+M2cXhsGAv1UZbvSM/Kku0xG4VUfED1YS0GG3nnq8I7+InsNOSMJxl3CsbU40poS+k3ojjeIshf3TiMHoTTMQd6lg78MJaZVG7T750E0Y8287Lf82dXNdgfD6ZY6T76uZK4Mvdc2KqSjfdJ2vZQeu9/HpmfzP2MewbV4m1+pDTk6Ngyp63bQl9fXR4b9zHB9UaFjTaUUHJLOyuh0j/gZ9E5QRGxkzw0vtIVteMIos0Lz5uASC5nGd5h0ol4CCaeGg+dGfIvybdRs0sMHU+mfBOP4vplNnUIJwAMmJ4cwaAbEYhZU/nFqYkm57LycKdlJMosVhTJq1eN+q/i24OMHg4tgzjRJzywi7aPhS5l9ADh2B02sk+iC4i14qJErtiGxNCa6idPi3bDaQTLGf6/BNH4MUqzCXyVwXmR2CvsBt8w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON design document for the newly aded user_report type data
> attribute reports.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

