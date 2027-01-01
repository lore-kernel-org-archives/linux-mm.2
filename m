Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0797606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 13:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FV2GsrEo
Received: by kanga.kvack.org (Postfix)
	id C78456B00EF; Fri,  1 Jan 2027 08:31:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C29556B05B1; Fri,  1 Jan 2027 08:31:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3F4F6B05B2; Fri,  1 Jan 2027 08:31:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9A52E6B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 08:31:19 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 227CCC0481
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 13:31:19 +0000 (UTC)
X-FDA: 85607993478.15.DB18940
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	by imf12.hostedemail.com (Postfix) with ESMTP id 47A374000A
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 13:31:17 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FV2GsrEo;
	spf=pass (imf12.hostedemail.com: domain of vineet789thakran@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=vineet789thakran@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798810277;
	b=nVWV28jorY9hlkiZk0M2AIalgLDGEpvP1GSTgb4EcK6j/dCBdSKyn4InpVnoXrEdhHfhgs
	avouOiweWSzsv/mSWSHs7eGijZ74m6ah9/HhAl/5lHdn1EGmnEGe6p+4uaVVeIR+JFu7xq
	1Ka0bgb2cNoYkt3bXHkKrp/8Hb9UG+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798810277;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ko8xp0Sp7RWIUayOy7+sdfjNi4dsGaWokZ87XhENFPI=;
	b=HstSRzV+djfeTKYLzJ5Nm5tp03CsI+17k3Zu6khvEMqgM6/lqzdF4ug1qx+qHv/xHh5z4d
	eAAkAshWKkDL9yq2z1oQip5eskG8ChAn2lLy0QZcSfa7XBFW8gC3TbaFVsYViGtq8aKqqi
	catNJetYqNrSeUolknFDaGzzi63kmKY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FV2GsrEo;
	spf=pass (imf12.hostedemail.com: domain of vineet789thakran@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=vineet789thakran@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so2435112a91.0
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 05:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810276; x=1799415076; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ko8xp0Sp7RWIUayOy7+sdfjNi4dsGaWokZ87XhENFPI=;
        b=FV2GsrEoSRZobjqxvUdwGiSKwigkQGNZ5rjGcIeqOmTVMaNd7DlMUSzLVKkRFoOq8j
         FMBcSfnJAKgtno4fXsJFAQV2yKsJQ16LcetusQnmI648+Gv/vuUK4ggk8TidtZWTYjTJ
         y/mId/ZZ7phTyamBt3y5NhLUUkYXygE/FgEavbTeCZzHU9l6YHYTBiMPGtYLRLV5u63e
         CMHnQVtlD8vgOm2HFkUzJs4hvHN5nkiXellimUTrE6K6M5AaV0DT4UUP6T0V1WR7wAtX
         sQHNMM1JMlq//RriP9zi0ZMOOVlcThsu/dErYMvD2GBqgRBXP76P7jr1+ZualRVfQeMJ
         wHjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810276; x=1799415076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ko8xp0Sp7RWIUayOy7+sdfjNi4dsGaWokZ87XhENFPI=;
        b=QPW7SVj7I7sfKFRWA5o46P8poEve2rfO29NSIVP6SMWOqbdkV7c9LGzplBZ4mq7qpZ
         Cw9ZLtMIHkBi9rePENBiKZsVyi8Yx3HHqrcajl2H3b4Zeq8YdS6q8F75V1Af82OPnE3v
         B+mX7PNwJ6ueZi1d0pNiYJgULyVGu4tCHiq8GMfQG2NK8LUo7GX2OjtlPFP3tk6icDAn
         yFgT09LJHifmH6KGjIdxbUYgpnSsTF7lJmmcBV/4qNE37XDZiFAikKikv5p79ncOLysX
         y4Lm4DWgDkTv3O5fxLtwIBvdjgB0GTA6NVNEi3QVQlpuSPR5Xfog+zx7jDwD6GCSMU56
         7SfA==
X-Forwarded-Encrypted: i=1; AL+hErFTuoB+7xvhJia/zA+0DvMB4A7hG3OK+AwZ6ltgr1pOqfhyJmv5r+UYX6OvqHGVSB7UaXFmA4OI6w==@kvack.org
X-Gm-Message-State: AB4q+uGD+FHVwa5YjIpTWsa4imJ/pNh8KnsCHYKgCGdRshDP1QT3oNLF
	lMsQXd5QlLaYRo8T1x0N8+oTUjrsCeRgrEmL3Mf2Y++5opz2GzTY9p5b
X-Gm-Gg: AZFdTZcqCRenaF54YYoYqTmJsEOQ4+EDZASS2Tr3fF4T0UInPWxwBnyrV1uQnBPC2RF
	GdEraUQpRPkFNn/Mm7/EcPno+RJbUGPKzNc+RZICaDtlmHnMshDF+GT+ZOKsmYzNd4fJ2n5ShDl
	vrfRRiYUQikj70K9o45nezYHG7Rev/jUsKJmV3/U9hQKDyZsN4S/PuxU/Y5SKTY85Y0g+zE70k0
	wqyI1vLpqonSXxNk6BdIhS61Mhdtxe0Imav6nnl7btrKNFI9zBW4391zVPDL7gdjYwPpXCRdqMw
	zhlkdauy7b/rk+134G5O58P4x76ETmWTfNKjc+Q2OXqGuBh1DdX5QhGvEZBsITIejbIG/Lb+1wP
	BrHES54YIrjjZc1Px34RrM3XIFS3yW4R/xMgnXJWVnr/Q7dv+KyAZEoT8iEQqcOhmbjiH6yyN5v
	6JcyZ1HSbabTsVteHM7Gu7TTha/21ApeGK2HpThHXPy0rDIz67Ko9SyKPNEMfFRzbxHroIdvX2U
	yr5RLeIEOe1WEN6hANCuMEC+OLfu7GSFMiHfGvIf0/LkZwsbeDkXHh0Wcktqvtmgy9jycc7Qlwf
	3HrYLc16fIK8QCtUrw/k3O9l7ALhzQO3D3RaCpDOF9xUL2OLXxOs9OJvM8t4Mw==
X-Received: by 2002:a17:90b:268a:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3bbbaf8e1c3mr25291382a91.7.1798810276077;
        Fri, 01 Jan 2027 05:31:16 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm55923050a91.8.2027.01.01.05.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:15 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH 1/5] mm: kmemleak: ignore the KASAN tags when splitting an object
Date: Fri,  1 Jan 2027 13:31:09 +0000
Message-ID: <20270101133109.748899-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222161059.2390225-2-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com> <20261222161059.2390225-2-catalin.marinas@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fbzqa9fp8pepr63yzebi5534ac6e6bro
X-Rspam-User:
X-Rspamd-Queue-Id: 47A374000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798810277-442042
X-HE-Meta: U2FsdGVkX19J+Um9hXEoBQemI16ZxA3btEMvMlKQuKe9d8L3L9LHW0+OTblDyK1NsmGc3D0FC038e5SgV2Obo+nebVv6iMUEOX5jSB6Ni/gS99ReXZHRU7ccptTUoTpbgwsYonztXXnDfVvMVfu61e6QOXYaKDHR+RWI+G61eHUDD/W1owMClRUdkOB4kyLf2rdF3779MbgQOUOJvDHfaKMeKoA2HLUk3cXwVvxp6D6ujNTPJCKuOvrKubDyec8I6LV4A3b6dejdBiaoYrExw/OyCnIsV16bWLCfF3LtapU/8+4VKLpYUIsBSdI7z6RDEqNaRi+7SegYVhXDVvasJ6gdYXsjnNABtCs/RympeOsgF1SjCx16FYiY7tMTDksh+ZnRYpQUG78VtLV/Ml52fcJbLbbS46YMaxAdbHTes18/tfleMtWGODnqGBw4Px+1lizUbqOusjCPPmov1spGcGr9stdb7eyq5ViYxJk7rgDo92ZgEao0cnH1EWgmtiFhUhTFi9mAxlIog2Z5+Al0rzkMe6WsV/pAgJTVe7jdh3zRUv1510z8ja5LidVT6IcxQiU2BCFUTP0QKyjN3n80qK2vRPW1Jp+z0yPz7pQHsKhTkKP0BLgbUeaaVj62N2MOXAtjOQh6gX15A6YMGOXvz7xKzQe5dox10K4MA4B0do1wlH2uruc4+47caqCOPZHAfXLCLg55CRFlfPay448SvV9PriM+gyFZ50g/jGu+Ib9uZmxPtDIxDrDIHVQ2qejzkW6OiVVwvcgJWcMtszH8X6JIEzR5vEHLDOvTPbfnkwLIdhNvkH22/UYyeHCud+DUOsJKG2gQk8+EKrzwjO69pUb5srhSFeJgfgltlsMtz6GESb2rbfJ5qXkZT6Q6GSoUDm9RurfMvb8cWuFki7hizk2BtVVVqrO53xCvJm4LdnQdX/MbdFNKaSKoybDUbuF4VQ9QF40kTBeuMFpfQ2Q
 Fpxk4MT0
 XNcdEgiUc1du7zEym8KGTF6O4LxpTekeQ+hCI8B+ec+Q6lZXZ1B0YNjmvGshFzK1jxRZ1dkrgJAZmOCOQhiTxzxPrL6GGvO4nNOVkV2LWElFMOZNdKhOPwXEhSBHpaU7TIrDqAQreWBQJzF6qiX+iDswe5KZpRtBMp90Bw/egkv+dHpGR3pntoTNeLgufrWqLJJhozl8Y009df3PWj8KRy5+WiwilO/5tSPDJ4nTmikBDRbyVD+EJfSJroSfplVz1tCHsrPTVcHUZ/5QRENvdIuKX1Kp+I4RRRCoODA1A11CwcBKAjtgn34t5+9yTdvTphkPUALvYuctQlbKDdLYWrtdRncEOoUM2CQ5RqolGLFondVXA1gYa9eazL5Jsy/iNdtRf44Cbbrqlhw9ViyatrUUGPp6fBhaIAEVGtZ4guh1obVw7iHrZLi36EqvHmJMb0ERdjQwqrGwLlfWgD9kJl0WG+ZBCPobbIl9vtvP9GqjHlm8MA+q3qbXUWJ4EwNWL287nkHBj7IbNvB7sUeY1xlr/NGcVauwz+cgsARHQA22Ym8QfegpwM8rqSKDOSa78Iy/itCCGreWQpsWBtC/XY/N80gJ4hNMXRVzMtvEmP94Og1lPg+j+Nxr5YOeDsVVUkakqattO3/JkP7urAV5OUEe6i5Se0BGZyzU0CgqFX+g8X3su8z8+bLPCjhIAnuxde3TX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 04:10:52PM +0000, Catalin Marinas wrote:
> Strip the tags before calculating the sizes, as already done for the
> object look-up and insertion.

Reproduced and fixed. Tested on arm64 QEMU with KASAN_SW_TAGS and
KASAN_VMALLOC, on the mm-new commits, before (343afb039e11) and after
(7fb4c4ab7631).

A test module does vmalloc() of 16 pages, vrealloc() to one page and
keeps the pointer, then I run "echo scan":

  before  oops in __kmemleak_scan(), unable to handle kernel paging
          request
  after   three scans complete, no splats

The change looks right to me.

Not covered: a partial free from the middle of an object, the physical
address objects, and HW_TAGS.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet

