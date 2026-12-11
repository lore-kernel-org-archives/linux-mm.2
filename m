Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9EE1606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=puyD81Ui
Received: by kanga.kvack.org (Postfix)
	id D909E6B0722; Fri, 11 Dec 2026 08:49:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D41366B0723; Fri, 11 Dec 2026 08:49:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C303D6B0724; Fri, 11 Dec 2026 08:49:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9D1286B0722
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:49:41 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A345040A54
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:49:40 +0000 (UTC)
X-FDA: 85531834920.11.DEDB273
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	by imf12.hostedemail.com (Postfix) with ESMTP id C00DC4000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:49:38 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=puyD81Ui;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996978;
	b=oiNcROyZaK9kF8mPqhUnV7fhy4GUmwVGadS6LopHU43UR34jN2iYHn6+ojzgR2LL4YEVUS
	Zspro5dZ538R2gH0oXgOEMHYzH/MbImRGrTMYMryss7e20uHJmSW1uGxYVNGsqZP08dIb/
	w1zEFFWls4TcC4DxxZlsANg2zzZgZoU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h48sAa4O0u3P+OmVkPZDFGwX4kA5CF9O8IKyy8OFnzM=;
	b=DIaZRZouFfz/SvFsgQY5OImrzWuDMVBrdzNNbfKpIfI9CHJClYjkBrB3MM0tsDKvE4tVAh
	XaB6Rg/WrkuZ2FWMYn/SrFJEQpVWiDVtLcIGBsHkPY6EMK5cSeu8sECxKq3XfPky6c2y++
	iNUDIhV2dOrtzBk7zU0re8TVqdZBeiY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=puyD81Ui;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.130 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so247903a91.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996978; x=1797601778; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h48sAa4O0u3P+OmVkPZDFGwX4kA5CF9O8IKyy8OFnzM=;
        b=puyD81Ui1i6GCVPtq+Y0u8MCzM3YRzZJNhBgcEW4y539YtuPY/wOBISd80oQZisygk
         C2cVVkbsWkmC1e4Yi/c6fYim2vavtHrI7ewtj14RR8N4rdBSLPygjyWd6kpTsaxBanQS
         qDzFGRVdWkBkrE7gVuQRDFrnGolESkNIhys9Ly5O5E1MR3bDASW5CoaKPZAEHUy5N8uV
         sMF7VcA8zA/lDvErW09xVC3wM4zR5HkVVNnQB1e9CvVg0pSqsIIJ5IWtgrzQQrvolb0c
         8LrGok8n2LV4unxTs9xISbH+FriNP9RaNkrAosgLewpclNa7qzItYld8hiTFJgikjzh/
         yi9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996978; x=1797601778;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h48sAa4O0u3P+OmVkPZDFGwX4kA5CF9O8IKyy8OFnzM=;
        b=dXFqxZzMSaxRvIVJxNy27ICnwXONl80WIDYcZKNnGGlMyhIjiC2KFbE5+3OaTaBJxh
         25P5OBXx2Pg1E5XCpv/GAQwYpJ2+/KAkkMan8FAWj7CdYfaa7STzgbvTfXNN/r27UTJC
         2N2mTJDirxwEJtoV0PANfJduM2MHTXRF13AIIKT3eY/nnIFq/+wPo1xYF4wMvwXGnaw8
         sfWvKwQRF1wNVEI/iVuoW5lcObuEEJZM/WuqjQGcW8h43OiC2JHm7RmtMqxloDV+cbC/
         MdIcZTFn9v5abj9fzIC04FsnS+GegCggZB6tLoGs5E8JdgXn40aJE9Jz+lsPSA+qJTv6
         UHoA==
X-Forwarded-Encrypted: i=1; AL+hErFa0Pk9WbFWJi0250CtrAqj9DBJqZ5sbPPS6Wf2PP5mRSLVnH7IwNUaKUO7d2Qr1OW1AJ+eBCeQ0w==@kvack.org
X-Gm-Message-State: AB4q+uFzHIq5G+5QBU5jcLG//A5RPQLGZ+Z1QoSj4ImzUoGmHojwRml+
	OplDbkpYnoRDnrkRnxstvcCTy0/ZYhVcTx5J0RMYeF9NO1a2ISi1zX1V
X-Gm-Gg: AZFdTZdjKAjvTh7zlETojbFIkGJPTMU6EJF6+8gzyv1++kiNxD464FmQHdGobNXcg4i
	HB4JkascigCgyJPzdUqWbaqWegcQ08aLoZvboevXCKd97uMeovqNoVTNksQsPvAXdaYu0usQtsq
	51ndpnhCqCkNts9oL3q37E9XlR8XcHGvKkNBui3SN4u6sJmG7hjzKsWmikPLdOnOIrxeHr5ur39
	JonpphE9gecV5hBDOUdVWqcFIW5jnDg/yNbF9VSy1dM6zS7DiciapW8LTU7I8wUh1cXimSg0jqb
	BNA/cijKO4aId/fVukCQnbuqwEE+blwawsVBgO4oY734MFrzdLvlUN/W/EoGet82k9dvIO8FX2Y
	GXJQTKy86QSkpu43D3uSoClX8XlJs+2jVZkBuJkvOF0wBbqhOkN2q8gp1NL8AMiT8M1F503YYyM
	sZL+Rg9Vyp4W2LGE7LB5Axokn+wbq2aKRbSfDT7ZgGFYqachxFNkLbbDSw1HYPX6ngYisjiLXb6
	R//WQkWtG9Hpva4q/xVYL3qgYzBaG9hYDz4lW2ewbbX2+XipQ6gk1xhN4vsguAXt0G17TW25VTi
	XsY+4OQsbgM7E/wLoPhCECQsXBsAoHyS1aBPTKuTnCftNiAo3s9y3ujI+jc9iQY6UrMTWSLxIcH
	129aSV4ICy4kbDph5Yo4rw2Rmrx/ALHycGz2QFxl/dpCP9m2CVA5ZCEKViBJ6QA==
X-Received: by 2002:a17:90b:57cf:b0:3b8:adaf:261f with SMTP id 98e67ed59e1d1-3b8ba41b469mr2209534a91.2.1796996977606;
        Fri, 11 Dec 2026 05:49:37 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.49.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 5/5] mm/damon/core: fix 32-bit overflow in
 probe_hits weighted average
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:22:22 +1100
Message-Id: <179698094295.14.261436659408459634.b4-reply@b4>
To: liujinlong176@163.com
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <20261211030914.2026084-6-liujinlong176@163.com>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-6-liujinlong176@163.com>
X-Mailer: b4 0.16.0
X-Stat-Signature: a3539h84k3r3mhpu1n55eu3rhuk1mfiy
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C00DC4000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796996978-248405
X-HE-Meta: U2FsdGVkX19zD+UxbA6r7lUHre0WAh2gMfa5jcVeLejWO7viFF0tkoMaN2nUgf3w2mI1vhFVNi6aSu6ZLMBF++OQdJ4VbkREVMysB4HFAKUDapT33UH8MttiFtJjtwxettAyTf/ASWRE1MtougQmm7pd6C3FwVLjwwvEFfiQmUkeLo/pvUGwShBZXpwOTZg/6RSM3VqvIw+CwMUYqh24uxkS0Vxp0UDAvNR8uIWfxd4iCvYyhHIgyWWR7qJWCClBcsle2x1c+KUJ3mX6zVNzvcw/7PEBu89Zk6y6b8ZdUXfBt8fAAj4+uwUTmYi9g0fa7bZOOaIbS8TbGx+wrtyo9UNqFPJ5CUPqx4Y2qoLfdJ2DtDPJG0PL0+aTfiyPZeTSRiEiuxCRTtd8AeoCxMKZrUkxB+aindpy6cKoueI0B2nH9jlKoLZhLpTwxrKdBMjo5uIaRfH9e+PcRZwzKDB3iokkjKRXZpx2ezAGfLzQ0cQCoJVLy6PzMHLiEufHJoRRTT818aL5IssQAkeWNTnSc20W9t+NitZpUPPLQaAAR6VR2WWmp8zb2CymLp+GngMUTt0pFoHL6rTTrUa3I7LBCnnsuU8a1kSkvNj6W3eCdw5mT/8w9XdsqS73e6z+0mDU4G2+Wwi/z4idK0BRzuBC//6Jgw4X81ZurHsqcHrnlt50o7433SRoXN+oSxQ9Gaw+WC8umc4LZkn4F8j1GXxL49DRtMwrHzLmpBAefa1bs19f5LwCxTqhtbh0x1Ir4uo8F1DcmmDboRN2SAuZHtVjyKRZ4HOiW/gJms1XF2oHXaisb7iFEAjEeWZSm13zS1ISG5TwPlwQaV+Gewc3pBpNdvNVwrBa9V3mJeSUjx2hGRlkC8nV7KQOiKc76etENprkF1zMYhj+MgoNEsRHJqQwz6FEcCipRzQ131mPKm/rg6eYhb33yZRRowIDi7aRSAaAQBvaHupmAqwT1aD21vy
 ZbqNvCnz
 3VjwV869cQJeo62isybjaZi1TltbRZvfbCk/LNAr4LOfsDWodF411UkLX3rVEv7Uih3XIPjatTjCf0K4x2VipTwbuW19RyOTopx4zBS0s1H13Bp0Gyet2IeXqS8PeZ65NmQw44QaonWOgEt75AIe50sEiYlRN+acEUqEc9mzjJuR3VPC7l08aPHYDozoCE6v7KKaQy4jeqmV/Pd8ue0M2ylcxOvM6VzHh1a4NjByhkWDCxUL90FgTAbRo3jxYCWFfDfMn+qwkJinEUy4XuEOSDiB+o1HQRq8Ja39x6KwJ1dpJwWrUptsJ1La3nE1AB+nofKT20YPk1q+ioCm7wRVywopA94Z6Gaz0w9omrV/p2TS6K8QR67XDBx/BHysD7BqBWDwWCormMlBSwS+ixyz1Jvk6uHIaitl79IBsHCtRnoKRHIDrEDNwXx0EjZZ/dFbXrIz03nXq2zVHGWm/0mL3fjSGnIj36UeAYuUrSC0Gel22rkIfoP9FEv6gJxrwFcNHA9PF+ghXtVFUJAiovuVR/oXkc4M5zJla3AYDsRfoc8nvXZ7dsCVwdcLGNdHFx7OlqVr4MDVjTouY5X9kQSuaPA4b40PdT96USrK6o26XSjlyPVK8qflYa5I90qMeNJZaiX4aBsICKJsqDvPr8/vzPYPmIex344QqLk1q2vqmc/K9MMkt0UsTfaqDldU6V2l7A7tPPLN1A6l/FgvcMQHskrRBK3OKMDmpRJ4uqEJ3ddzeDW4whJ5f35Uin0EB6t8MecLTh0FFEkc+x9jCdjpJwtCo9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi liujinlong,

On Fri, 11 Dec 2026 11:09:14 +0800 liujinlong176@163.com wrote:

> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

