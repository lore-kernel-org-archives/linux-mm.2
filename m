Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14292606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 18:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=sANm6LeC
Received: by kanga.kvack.org (Postfix)
	id 9612A6B05D0; Wed, 16 Dec 2026 13:43:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 90FA56B05D1; Wed, 16 Dec 2026 13:43:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 825AD6B05D2; Wed, 16 Dec 2026 13:43:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5A7346B05D0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:43:12 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DC2841C415A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:43:11 +0000 (UTC)
X-FDA: 85550718582.07.345D6E5
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	by imf06.hostedemail.com (Postfix) with ESMTP id EA322180011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:43:09 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=sANm6LeC;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.43 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797446590;
	b=p5/Vqm3t8DrYEJetWmoYEjFGa7kSpm9x7IDvzOTVzYaU2KN2KJU+OXCJN91jjNvbztPhsv
	nTftllFzYSslAdAHdV3Qo3h/hLljU5mm8P4khx7bS+ZIp1X8hp1NV035LKX9cd/W6TpLPb
	HRkdxMak4B/AC1Jj/I1r6+ZMv5YeWGA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797446590;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5DuFTTAvBJIfvD2IDg7XM1Jtfl+SfODGwf5R1EaS7wI=;
	b=zR8k1HJJUma5lRIr+zUYvhubr++FlEyyQBq6F5aJ9Fk68aCPO2UW+YUZLbI/eDH2dz5att
	I+uXsScHMRP0VcgDb8az+v6D47uMg19RA5I7PQxkpECf7rhqTRovM2j/WsaqovHcqE0Ybu
	HvnJBWbyo8CW4C0qPnFlStzzWyNkoCE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=sANm6LeC;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.43 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921df8ee95bso20868686d6.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797446589; x=1798051389; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5DuFTTAvBJIfvD2IDg7XM1Jtfl+SfODGwf5R1EaS7wI=;
        b=sANm6LeC9t/v8lvl2oL1FBlAVBXvkcWUH+etXt73iLHdWQbx9I7E4dZSHFZpadpS2X
         XP/Xqg4WTsNst1DOXPcBFLIYn1UyOh440tmF/JdP3RwuyO4/Mlw5Nj4WftxP3m16Vg8o
         cLqXbBsQxDtn4kP++dvVpYe0QDxEet4E2ONPnuocYTiMN5Mf+QQ7j2UGRcoZOhl9Z5w4
         7D/nI2Xpj3vpSHYAnymsPJtieySo0D+uCS2FO1G6kj3W9jnfjCV04j83YW0HFmWRXrx1
         1+OQV33TmlUFsVE34kzPyFuIwkkVlbtN/USbo+NGraPSNOjgAmqRUZ6QONbkSLXUMa2e
         //kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446589; x=1798051389;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5DuFTTAvBJIfvD2IDg7XM1Jtfl+SfODGwf5R1EaS7wI=;
        b=JLlmLtE89o2POhGRduT4ca1h2TLiqd3GGV/4tiOzDutEuFQAnynYRo0qW1oBcC54UP
         xN1SXe5mXdjM3EBNU5MAWH0tLuqZGKMHAHV1rx90NWPQfO7PMkcvM8HKdkmQGymt/B8w
         m9IUMIY2z9E4Vsc2AFscy3H9qTql+oouq3a++weujz73NO2Wk15ohG223acM4mqvtuPw
         4lKFshXwBy5VRyL14NJ6J8LqI7fuKU0uR/DWzce8/HNRgirZNR1DfZnblBzrG8gWRxhb
         G3DMNShQHEWcrbH5Du13xshHoeFCh7YpbGhbAk1SMtz3rQ7BWJDZjRzkDSWMuCncgUOU
         xZGg==
X-Forwarded-Encrypted: i=1; AL+hErHiWPtsOOlM1oBewovsgnXrPtl2CXxnnIWqi2DT8859rXsgSauQ2LkfGaTb79oEwC2m4Z4vlgDdHg==@kvack.org
X-Gm-Message-State: AB4q+uF21UvRgLlq+Se+6NQ5eeMN+ECfAKu5jhgt3pqOkREEwsITjlpN
	7PZOhwgBlu7qb6xEPA/RdsDAci2ueCxSyvk9wYvHUxWxFTeiauH923LD1MQ4DBzIEpE=
X-Gm-Gg: AZFdTZe6QiYs/U0pmti5oLgpeM7a0acbpynZod+nGFCDXZDwqZdMkboKJpLLosfJTPq
	zUQgZwN4M3CJ0wqqcNaLKrvb8DoE++Qi5su7of6xRTrNwrQ2oxyV99Ns9cZjITOIl//jACvNeSB
	sUrsNIPp4NmuyYeuFWeeBG5bLpDReAbZ25p1rqnuEFiSw5QmEqH4Pum5U35sgqY21tZmMrL8jSQ
	sgVu4Eq9JHtVRts8f6HCsqWZsjUfCFEG8Y5l6HQ7Y54xbU6pEgZfVJ4HOGMZRy1xPqXeQT7duaM
	8r+MUaFVfSGvbvpDiM6DwNz2yRkfDPkLms/p6HPkZ1FPOZ/trVqpAwXKhB3gm3rLQG7mQSPeEUN
	yZgEt4gP6VFZ/aNmcO5Z9QjKzJeuTLmGoYlFp7tYfo3nuDQ0IiBUX1Ipe+LlAmD2lZqpDaCOrBy
	V87Suxu1RP1Q7PgAVKahN3BVjXBK/ymTFT6xGx9cxLoHdy9dzIj7+9/+4gI8EUdD5tewGI/xNOJ
	FuOoKuzNggJFp6Ma9oU737BNRG8ho293I4QuAcMrFolNnDZahyvgl6XXrl5iyp33i7oTW0JWXyo
	gUGkMalRd8P1z4+uzqtAxC0LPNPdhoVsxTFMbouxgsPsA9jkDPtQ2WoWcb8+e+tsItO+MWCw3gp
	LDGyro02QiwmWSSVCcbCk2AWYsEOO
X-Received: by 2002:a05:6214:c8f:b0:924:3fe6:f0bf with SMTP id 6a1803df08f44-9243fe6f346mr31533916d6.26.1797446588946;
        Wed, 16 Dec 2026 10:43:08 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9244a083dbcsm2489446d6.27.2026.12.16.10.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:43:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Zhiteng Qiu <qiuzhiteng@hygon.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, Alistair Popple <apopple@nvidia.com>, 
 Xin Hao <xhao@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Yuan Zhong <zhongyuan@hygon.cn>, Shifei Ge <geshifei@hygon.cn>, 
 Jianyong Wu <wujianyong@hygon.cn>, Shijie Huang <huangsj@hygon.cn>, 
 Yibin Liu <liuyibin@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209100651.3001415-1-qiuzhiteng@hygon.cn>
References: <20261209100651.3001415-1-qiuzhiteng@hygon.cn>
Date: Wed, 16 Dec 2026 13:43:07 -0500
Message-Id: <179744658784.1830275.14457948888165346776.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: fexsgnesbf9gmqxadibpzidtqzo14ao9
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EA322180011
X-HE-Tag: 1797446589-336623
X-HE-Meta: U2FsdGVkX19gJc0bQtmyp4Hs8+LJxsvYcPU7/O2PuM7XcZZVm/Rhf3zAsmC4hpoa/Og05B1TnSiYJhgQw8LgTuyRuk14qAkGts3SH90PQTebCUc2oa0RZ3sQc84edrHie80h7wfQc+dwz6Pa2wKFwrbf/iSkL/CkL/aj58Ep3NIPS+vh4yPPrj8aAdXzjoI+g2OGJ68/w/L6zbw11yB6+KLlxiQ8QCdbOacYgJwQa7601wn6qfZnH7GzQ6twKlZX00P5ytnlkL0JfUAMrB3vffYq/N8b88+J/Od6LSAVeatWevbBqNZ/DRdMzzbqA07jMu3HhKoD+DbSM3r5+w0L6GcvnoOvQlI1/b5r0dJZWwWb3lGibPASL+iHWSMSZNwdGXJ6iu02d4DaneqD1DEAtNXaaqgEp/BuAfktq+kzGSoViiixWkTz7DPhgS8MpNF2cH13/zQV7KVRHP+ID4cqTL8/AZOlw4Exn46lUzgI4rcSSjE60D78RNr/4RGgU7LHL8cd9I59M2z31YTCSAaP15L6RFdGKUcokljo6sqMSYA8Q05nWsAEKHTVJqYLFnwV5fTkCoKR5FfH78aZOpZTkOL2y7X5gB2VQ3h1/V60EFdpsbQyRbseHZQSz5e3rnRMex5e6AtBi+HELnfTmUPpmtfim63uFFUUbpIB0Y+XL1OCmgzmnmKN4VpmpfLeTo8qxqssBU8fK3CxSfvBxcRS0tOQjeOOaQI9WvQJChQLBaaDm4X1XyG50ZBoe0VwPumQGSSA/FoZLlBEOrlGRgiSHSOegE216bo6X9C2AMO2NXUgo8V0BsUHChoT+iLnvkGBtUW9drnrLqwtyyrv9bR/JFiDpJA0wzW/JA0X7C5Acu0WwhPAMGniocObDILRbppLVaEyhbqlvHuBr1UE/P97S5to2WbosGsyz/RH1/Iq8JBLCt5D8KVY4k+f75dY8U/DcGaNXnuI8S2tmcqKzER
 wQK4aqLg
 EHE0SyeE21h7loLouRmPmT+gie5df3fcH6eGx8xRiX8QFeq3PMwLbzST5Ms28rDZUizSQqNtXKsVpml6HXDOqrA5XbBCdulqBSXOWiiNkCnI5ZdSHmHPwHj+9Rk4ijsaBIvCS3ZfIeRWDJ3ozpH513C2IzJuLBZuLLG8zrflUFcMASuQYid7EyG8FQm04MoK2Sx55sDeHwZs/9g771bD3/+dl0LQPM9C30rFDTfRt+lJlgcY1y5C7hkHxvlY7HGodjYRYjLKrxdmE/Q3iDPTMLPvFriTsmuPH/+/yAXY1QTikL9JykEMdMk540xhBbo4GKIK801o8hOb98dOu9aXwOQ+R06jMP7G1x23O5coYIgxBNGhwT9YAi+YlZp5w4v3iNsuPTDQcJoAqmo37AfQsH+ETzIClDYnbel382g3b/B8jZlX1azgT9BUEv05EPqCpEzvkeatL/9UpGzpMWmiJyr8uqvE/X85tbwfMkqYqyx25sjZBpbodw77FnqT5TAriEIl5Lqw0qA+RwRuD5YvtqGuUR37xTtl/5VKcKCYRNrrbS8gaVXFBtos05mLkz8yTR9eueCgOcFk+Dt/MSmMlcK3ang==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 18:06 +0800, Zhiteng Qiu wrote:
> With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
> across the three seeds.  With balancing off, the changes were +0.5%,
> +1.8% and -0.8%.  The last two columns divide the system-wide increase
> in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
> in numa_pages_migrated in /proc/vmstat over the same run.
> 
> Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.org
> Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>

Very nice results

Reviewed-by: Gregory Price (Meta) <gourry

-- 
Gregory Price (Meta) <gourry@gourry.net>

