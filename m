Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3962F60A2616
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 08:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWNMNVrc
Received: by kanga.kvack.org (Postfix)
	id 4EB736B068A; Fri, 11 Dec 2026 03:21:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49B666B068B; Fri, 11 Dec 2026 03:21:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 363686B068C; Fri, 11 Dec 2026 03:21:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 120B86B068A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:21:54 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9A864A09D6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:21:48 +0000 (UTC)
X-FDA: 85531008696.18.35EF8EB
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf08.hostedemail.com (Postfix) with ESMTP id 89DDC160008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:21:46 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FWNMNVrc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796977306;
	b=IoECZ6K8WSba4uQ7g5opJ4JtGFhZ5T74ORxnSG4/Uc6h14+1aODyuOWSRGIrwDLS8JstRV
	nf6HMDc5MNrePfPM9HfOYMMT1gTCgKQMnomugvWhxd4z7GagpM7RIfjirVUHo5MZ4rIEZK
	3F1afHgfTqfSBiiwDW1cdzkihzT6plU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796977306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
	b=j/OHjgFedOmt//YNNhwld9PHr2cwTMh/AywQJ446qsd23YmMGf8X2Bzl5fqSGYTU0bLnqQ
	doklyGygTvqm5cC9BkKyDqaWZEfzL3N5ldlFo4EG6Zj+R8Jk41u0TQo7yFj7cz+q0NTDL5
	eYw0RxaSJ4CsvtLTZTMr/oxXHg9Cpp4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FWNMNVrc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so4977675e9.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796977305; x=1797582105; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
        b=FWNMNVrcRK3CyAGNlmLkwVQtxr7OZHPVfVQpJMqZd7HDdtBUqs6ORc3xIAM7TApacg
         QOIGkGKJHoAbhP/9lEYxDfvIieA3OzuueRZ1XJpf2ACVZvMDnU+027v98BkxBJZnPwCV
         P7KOgn+KCRp88mxYaoHLz+3l3HCjLrwXS1lCE6JBbNoLgtpY9bbfN9sIL/zJ/fKgC43v
         FKPe0DlovdMo7bXX2Hs5ufzi4s/FamNu6G09rWVQy+zwnOCteXSrTWnU1idZCsYmKUFV
         rG3kZVXwbEjN2+tCHPJjzwv27+Pu1L7T52n22XCzVNdghiswjL3/2uc3AVmyXpvJbkpy
         T25A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977305; x=1797582105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
        b=R89xzxeQrEjMjXAOOvlwesG/2wp1AE4c0N8ywJaObw6iR6tdboOTDhPrux13Hc+x7X
         yN2S+NiikLHszOlmIUogGmQlX1k3Tr32PCRVgtLfPaLyhU2uZI0D+ZG9viLJU2uaLDTx
         qptH+9Zrq8UUMKLBVaJyIKQt5caDNnCC/lwMT0cRtYKvJDhrZg0svhh3yg4RsWKJtdIT
         Hi1Vv2Q9Kc+kZzLBn0co4iRHIRlWazvjUNiKLKsh5EWB4TQunKw0+9/ShKq9bUpEZNKu
         o7LaxCkAgohaUwWvqmiDfYR8/hjOaDfQd/BHBSfWulKk+cV/EPSGfntw/PD1+Xcgq+yN
         6kZg==
X-Forwarded-Encrypted: i=1; AL+hErHpFK1dlbN8st5ANgZZBqHdwRyezWhOcZnuJEnlDJpRr/6d/6yn9C8sjD5IO/AzhDTeD9i9xQH6og==@kvack.org
X-Gm-Message-State: APuU4Z/QyQtJIPMCdBI/FcoRCHDD+8UCM/A+3omjRyzvljjBUD0eDksJ
	ikQDUJ8Ti/3aFopa3l2wLbQWaMAJEMPmZhHMG3cNyZhB9YfKthWMU+1l
X-Gm-Gg: AZFdTZc12O8CzmGQxFkREnyBEhhg6bhpZZkXBZYvfGU4XdTwNl6eKqpSpVdRogppUNP
	jkDFsxiN+S5jDfGpTukZA7OraCrJkWzXla48FeuXbwIwpVSqrqlgecbxPIlPYOu+Yy2dhuqe3yz
	CLK8mi+z76/f17UBfpI6Vwq+6xP359jWyneD1KgO2QuelVIYSUCfHaEg6TjfyFv86MUyVcAbSaC
	NeD2mTc+Pk2iSgifLeDj48WkX1tvWu1bT1P3MwGLRwxiBaLWYBcqPEAw1Xu2UGmsBXXFSuDMPeJ
	ira6Os2Ya7K5MuFwQDbbivRIQn9II9NkTyCdXGAwMt+w7xUdca73SlmbSaVtjVieAK0VREHTBp/
	DE1IafCK1eAWjUMVNkuGPztxoknf48ckFQL6ev3r3n1eGSEsp5QtpQtEN0LQtZt9AuyVupdBBam
	rQfI9v5q6Ka5PiEe1jMd1ZxhCowYb/7vD8etPb2IUT7GCV5xsQiCH50y7QCn/MkWjQqO4rtS46U
	xOU96XPrS1qbWjYh3tY3R/zmx0L3Js3DoxnU5cHEJiswJS3GA87OW0/KMyUrri/WIZ/oKKCLYUI
	6AQ4iqPHlfGP3bwrdljmkfT77sA6KtlSB8F2x+im+tM89M3pd1i6rMWEbyjWkn1wxx+EHs4Ob0k
	NWQ==
X-Received: by 2002:a05:600c:350c:b0:4bc:2534:2e09 with SMTP id 5b1f17b1804b1-4bc27a2e38bmr29609865e9.19.1796977305107;
        Fri, 11 Dec 2026 00:21:45 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm27289815e9.2.2026.12.11.00.21.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:21:44 -0800 (PST)
Message-ID: <89b3b0ca-2f15-4434-8501-6d53d0c8ce76@gmail.com>
Date: Fri, 11 Dec 2026 09:21:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, kexec@lists.infradead.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org
Cc: Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav
 <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 89DDC160008
X-Stat-Signature: f3axapp4otxdphspp6oei79zckt587yt
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796977306-476713
X-HE-Meta: U2FsdGVkX18NREelF9wvPXLTVUkqHQWr3k1CAd3DK3kuEFN8mSJi+16oP5lNT1dlokQvUC+VQoWvfFH8DN339zhVZ3LVpawwSN2S+CvfbmfvsaTp8FPgsEUaF4yU9LjLa9JdoTfcPLElszjHaAdnXs8g4F8hmOJF12Bm7bPi4ftbzCoMsbJ90RQAtrVN8hg5+3sTPki/UHZi7x/1ZwZkSs1Ee2W/l2yhvGSoz2yzG7jSXK1Or554Cd91Y7Cdp0VjmiI62J143uxCp6EtQh0ZN8bEUgI6SXqax43EYSbUkpAVkoZXXUwzBs4qSacPG9eCQ2/y3xWjiyF8wvZW0DvbLo91vkjIUw0Y3DWTpUKywmIH4rpO3xFX4w5Z1NxC0V0GCT+SRC3JiCH0a38RDbGAy+TYNGR/CYw5LdlEtdA36ZVv8uwqr/aKAgz9TK7E1FYTAE5xeWqK8RdRkTzYFKih+1BfiTix/rIRK/pwC0aJGrJGAvem+aWBdkqkxKXG5rfaM1D1TRhhnSBCw8RWZI3Gay0Y9SL8VN6KEnYceKuYxxrn5aPyaPNRKKHMqh8G2aHxsI04jKQgFI5OvAi0OLSRE1c7mGZxJhL7ZO5QnpTIi58FXFMDcRKgk5aGMUKP3TpsxOvBMBz+iJJJXiHSTfN3OvNCcdAH1wvBmXFThOjc9Ie0hTkHucrXIW7Wbnz4GIf7pA+A+3XdpUUVilRJ6KeuMVrIYT2DX7y9J9xmLv43d3HdLpqGadwQkL7GIf6+rF38bzJBxMQ83v+LMhaJ/wQuag49pG+XX41pC3LDEAWqOCSqyLzpQ5NgoFtjIt/rwe7GIeob/I3aUY7B6utLE9u3b2vPaQzpZooR9BzDAoVUTimRDoBpTEShZieik4a2bGlzdk1YtYKFsgE6SB1Spup38ZyFZUzmmsOtMuUmC3Lu3BWrytKUovCMxncIcDVmRFZsyTiYjogdQqrN0R4oMqt
 1kss3DWZ
 wO20NmWOAZ6H7NBGtCRtphr1et3ElKLlYSLiITPktnFG4gCBOvZgt3Et6f5CTHf3oaEvBLRe2m1mqke1CLQjLC4rop7tY+AEzVicANJBtIhBUYkAa5Qti2jotvLQLfvj9x3nea+V5RXyS+a61VOMb8lqgTlxklw7mpYYyw08YDxAgR+PDQIXYtriMZofwneDy1R7ZeCH9GpXFNZqTVY+WOJNP4GJIjlGOIaYwMdng+bOuzMN+qAQKK17MdIjyoTeZqSIdqDl+tMV38jYDst/+vcv4RCZLMfMkCyCt2T+BuBJCUEEmDy4lDGmJPihqqahSZtkKM8czuSG5OUBzqE3wF0frUoGuKUlM4tSxvV1/fSpS7EB4tOlHluUrrEAzuP52U7aqY44CCvzkspGSzFiPLIf0I+U7Te8PdJYk08ojQnuZZZKo57Z2CgDdvK49CoXmGRf+M3bu0QVcLvqw/GKdADPzjtX2EX9pVeJ247ENtAhMecg74yqHrBWlbXa+e0zjLsC9WqOb0jU+viiIRnUyOqcV8UnNWdcPBMOyH3iI6ca0dWrgim1DT1SuSQ1weRMAsC1EAgW4cR3xlivCcur/pOiXW4DdvGqUo5JX0cbosdOZJ0GqxeacV4yst3TwTGXN9zdkOR7+UfO2u1lW+mf5a+aJSnSfn0g8Tcit9IpaBFf9+KemQOIgaOIzvez0/n+/9j2aqS3NADqMj+0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 1:13 PM, Mike Rapoport (Microsoft) wrote:
> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
> 
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
> 
> Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com/
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

