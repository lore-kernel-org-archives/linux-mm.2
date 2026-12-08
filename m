Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD142606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrDePSyg
Received: by kanga.kvack.org (Postfix)
	id DAEC56B00EF; Tue,  8 Dec 2026 04:02:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D64766B05B0; Tue,  8 Dec 2026 04:02:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4E116B05B1; Tue,  8 Dec 2026 04:02:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9D5C16B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:02:19 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A6A63160A40
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:02:18 +0000 (UTC)
X-FDA: 85520224356.19.FCFE351
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf27.hostedemail.com (Postfix) with ESMTP id A7F0B40009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:02:16 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wrDePSyg;
	spf=pass (imf27.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796720536;
	b=6PHlX3SxncikwA95lsWrvz1TtyqAWLQNwH0Ak/nJb2TxMew0L6Jiv22UPdl4tlCSO9oysb
	KFGdaxcqCqG+7Sgp4GGs3OBZfGeU2phhqOzfOhz7aNIofqap/00YJOPJLt1ed8v+5ddAts
	f03kKatCklNj2gXrZYf0uu+lang2d94=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796720536;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p0jWFKJfsj/7P3LNYzsK62mpvrCL9/swh9ewUUwPHLs=;
	b=Ow54NfKVeJet+FU3i5VS/MYW2KeizVluKzajbnGmepWHuPSPR/NVl06rqlKegev+AuW0MX
	7iPuM/Ya2UDXLy1e8TtFSUqVUHFBGwrw1JybD1LyOMleGzPEiiNO/xLjSs0IGCWfWc6Xpb
	dvWIT8M53P9mRiq0IDcU6shgz+Kcec8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wrDePSyg;
	spf=pass (imf27.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso1398155e9.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 01:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720535; x=1797325335; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0jWFKJfsj/7P3LNYzsK62mpvrCL9/swh9ewUUwPHLs=;
        b=wrDePSygYSrHfme28CdwsfycDUsmoV/6iRPlRxzViDy+eCy79wcgyPstsAXFJOmLf+
         aHHGx0chJTnXG7xfvpC7PMYzJJU+WVxHpPig7spCNFdLmUJhET0a2CqurqXo8zgRX9oJ
         Wpx7mtTk669CQVm3PymsjnwV38W7LpjEdbXZvwdYPagK8NgSMay/7zHyIS9FkYujNc3d
         Pzw3ekhwNl8M+ClqwD8Mjx4dZvMCBXURGmslPtYCodF34Cu06GuXH3cMpCIMiBmXZiN0
         z4N6vIsnSoBw9WkB/2U64GwghmO3QmHieIZR1R9jdpWqac2EBlujMCjA0VZPgU91m5F9
         hYVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720535; x=1797325335;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0jWFKJfsj/7P3LNYzsK62mpvrCL9/swh9ewUUwPHLs=;
        b=MrHBeCwPZ33JPO/L9xcFH2SWTbw7EchT6eQgI18stkOAkJCVj02YSh//F7v/QJQKGx
         ZU/VEW2pzDZlF7pZnAreSuPMjhzGUl3AA1V1EmNGFykp+/DaYRjYegygr7jxejWso7ps
         +9vLuVuY1U1Gkv9KJ5gnikm6n+0Xx8kS9ZtlPvRH2kF5KTY6bYGUy2n1bPLoB79EZ4kv
         KtV29ayRoUFhsJuIIdFlMAMMjZ/8RHyK+Njvrep+gIOrU7nR/DUbJsW8t2R75IFRNGGi
         Pb0epSIrr7moW4vd8hMnj+UnCBbKbRmXY7vhpfgGLfWN5aaselwvgluSzDzfACV/QbEv
         VXvQ==
X-Forwarded-Encrypted: i=1; AL+hErEh5FxMm9JTXw8wvJhhvZtUW31IW05SezFhPMxE2ehAFdAy8x9lZhGq1gakRQk2NymUGUS7Qnstdw==@kvack.org
X-Gm-Message-State: APuU4Z+KduN7bEZaYwjNPGg/zUDz1H0UnXUrV4Ld5/Ko2wsUDzKZOU3C
	v3frFfrb/mWIkZhOEh8MNU/LxiB8MReCikNXs5HhvrvIAHJk2AYTpbzp
X-Gm-Gg: AZFdTZePWsM5FKNG9nGokg0y+HVjVpC4ZYWINfoD3tfJ/AM3JIFkIkIj03QOfnwMVaQ
	rghjlmm5VYeSHCI8qOXJxnXFgFU7bP4Y+/jK6cZuWCXCE4Q9q/JqCCSxLnz9WlUs7jVny5WkvZq
	hI8UtnvpaOY3iWF6sDuINP3pEvHan/yWl07tswYoymV8IKJKB+evaaYItNw2gJLqlhOY6QUHUKE
	fLAIG0O/gSwIN02hDm7dmHyoACJiHBLwxO87b9GPAwUX/Op2JdUJ+akZ6Vi2pTxJPTsh+pAg4DF
	RUxyVl+ueE/OhknW41jMW/sxxXYjTUktCwciHHSYnO6aKKP+fyTApOjjnfFpGEIwUJNXOu9Yi09
	lKgYQpU1tntmX15SdoibdqOPdLCXmQS3fmfP164YVOsXZeEV4qzDkqFVHZPwihCFdlwm9aq4Cch
	NY/zrhrTvDUSa4SrMlBYaCt97t8A4lnF8h6XkK9/nQpZ6P82xYdEzOoJn7rHVqe9zmgnGHResH4
	QQEaYDDmJBrSd8Blk+m/OnAdphhezDYNBw4JysZuCKzz+QSUkBWXzpF3HrAp709kdRaIcrtEF5L
	vL9VY2ilwNCIYtasTFany8x5uDsjeRuuLEjhAUaI7o3fyeN5ys/VogE=
X-Received: by 2002:a05:600c:c4a7:b0:4bc:8f7:5e4c with SMTP id 5b1f17b1804b1-4bc08f75f2bmr22280015e9.16.1796720535087;
        Tue, 08 Dec 2026 01:02:15 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba1898sm85649185e9.2.2026.12.08.01.02.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:02:14 -0800 (PST)
Message-ID: <da349909-4206-4694-b596-70683dd2ea64@gmail.com>
Date: Tue, 8 Dec 2026 10:02:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
To: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
 <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org,
 Juergen Gross <jgross@suse.com>, Stefano Stabellini
 <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
 <20261208034431.2106799-5-songmuchun@bytedance.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208034431.2106799-5-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A7F0B40009
X-Rspam-User:
X-Stat-Signature: a3ucrirxhcmsef68g41j8i6fi4bqeb1w
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796720536-76285
X-HE-Meta: U2FsdGVkX1+ZfP6TQUZ8vfqAZ/oPalkZDQoZkEJeBzb4URRPs+01NSKpUcnyOZnUfeiEjjYEFB3Pu+HFqLebgHFB/rNcGs1gMePv39kOD85pm1whslnRq7YeOUHo/yPQ9e8EohZ8DGofisteW+aOzTvtJb9HYrAb7IlfhbZmlEsizDDS0xcMqbNfw8kK7xbmDPpwn1sO36jW9O5GyYbJlyzFvWve96vnV30EV8s9zX5mFZryvIEoOlWLXo191yuRXsWQHkw7HCAo0t6tX0lMfcUf8J4g9DXx5fd6zO+7kcEJCAGzlXl7+HQz0ZbRFbaUkbmvrbkjrS1cimuq4nWwlWADVSBgD5DKZ77uA2kZU7ezbwLovek+IMcA8sbk2JFOR40tezBsZ/lsq+5ZQAW2ZkngontBuep5XOMGmV45ZMh57UNsegpfCEhHypp5Xba6eNMQJUSVptSnJC6OzwjsUbvhuxqbfl0MdQ8O5YuQpqTSH7a9fF4Gy6978zrjHL1PNQphwDN2NQh0xN6x1pUgrjb9YbQOYbShYctha84gBzrpsmusKZCb+q/+JtSvb4UCu1yupsoy/Vm9nvacWH1On9y3xmytg8/IqpJ/uGjYsx97uayz9pD8O7PG3IxB361kQ439QdkKkw6rx1waWEo7n5X6QaUI78dXqtJ3/qbpe9Fw+zyuv4QyXUtPToApZKkVasQzloJ4mATsCExqCzbCrd+rG73L58iFazn5ujKU7WQhmasD49ATo+5DuCoyfIHLw+sU9MIvs0WupXAZQM/gqx7ybLqNGPwhXHQnFPiRYZe4hHYrWaA6rKdSAdXXKrc5x8qzk0509US8TQoD/tBoEnWmPTNxMN49rL64PFNzUbogMo67bHEtk4oiwMusowRmHISsQ+lFJVcpiYlaHCAgzrV4hdkJAi/FkJiIQaWEIsmnPVKWkshEpc93je0b1P4q2g29DpF5ILS59N4haa7
 4xjeO0qG
 TU7bkFZXQ9TJuCQadAga2MsnTvWjWUaH2kgqhjWIPPP/wZ5Unaxb/EHC8omw/Qj+PZupffu/6zdmsQksSYqsrlDBcQibCEZkf3BZ1r4r1sS7ARLGTxOjKph4S1zqsgq5S16Ny9BfGd9mMS/Bsi2HuYZkhCQRK9ZSnoNGlW8hXmPW+dDKpO+OFG50UV4oQVcAZQVyb34gq7t6yY0shkgqui3+lbbi6dH8+Txo3LpHQs4pZUwbWuWpsP3DSlNBSO8p5f+7qsriTvuAj/BuY3d9FmnbKfGCvmhLVm4O85v6FFw0EmZJzv01w9oMc8xVOQDZSxsxMq0BvCuB5d1FkFzMCNRk7snZ7yVk64yK54D9Vb8kPbzyLXn23T9h8GbHNT+WWygJyuiDe/I0HqoE0rsAYEVt9uc8bl4VpCGZhydPTMEGxNeLP03y7JiOT0f+pMY+7V/qkojEkhGJk9GwaFzZ7SBhCCizNYN9lgNLoQZYkWvm7CkwLgjxw5XCzRoZo2lEyAF0OL/iJYJV4o8n/Ux8dfFAJA/iTP8bhOPuw0r5sjnfUKxiNgdR5lKvjYnEVkiuCMULTPGXTuMKbeH4RFwHYoPV6czK0e5ffJ78pxu6OFA7zOXlYPAM/vJD/TqBxQZELMnw0GOjZ7P/VLwhDFheaqoGOOQ7vALBDG4XF6p2W3HkIYeU6NgVMSVN22NzM3V+xGeTnj8MEj540LH7bSRTocEjeG+ZwtXfh1jduK3LGEyS+vBiLECi73tYlmSU8PiL84OZh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:44 AM, Muchun Song wrote:
> HPG_vmemmap_optimized duplicates the state recorded in the shared vmemmap
> backing page and must be updated on every mapping transition.  Derive the
> state with folio_test_vmemmap_optimized() instead and remove the flag and
> its explicit updates to simplify the code.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

