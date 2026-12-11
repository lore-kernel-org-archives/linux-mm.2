Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AAAA606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUDZGInl
Received: by kanga.kvack.org (Postfix)
	id 307E86B071D; Fri, 11 Dec 2026 08:49:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DEFD6B071F; Fri, 11 Dec 2026 08:49:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AA726B0720; Fri, 11 Dec 2026 08:49:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E7FF86B071D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:49:12 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 887AD80A5D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:49:12 +0000 (UTC)
X-FDA: 85531833744.29.25113D5
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	by imf27.hostedemail.com (Postfix) with ESMTP id A63C840009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:49:10 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uUDZGInl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996950;
	b=LDNKK5IQ1gCeQa9h84V93qXt33ZoZA2FC+Cassiv01xjTcT58SIM+QLzWGMJ6yNLE1Aq/O
	731tdhN9JcN3y+KuK7mcegPITDfaXiDmDLUa+TSMAu79ZrVl27yasRG4qVp72KqyRrjRrk
	A8IMPbsak94Qq0U7QEz8LJ/siFdWB0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996950;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cmch//Mir/h/Si6gPZrWsquSHLQ2E9bsWSrdxdEbX1E=;
	b=va0UaSDxu6JF6OViNgayujC6GYaarB7RuPXCWrf5ONYGghHRsw/8/7B3vbll0BLnrUYcQu
	vsBkgwTkMa6lNDstwZcl5ILmpLLmeYkO/GxVv/JYJh5ncnUJpIhZYIMcwkOKvwK6Iuivao
	K/zl0hW6W/cqrQ9OJRTCkgOKCfFIZWE=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uUDZGInl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so269103a91.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996949; x=1797601749; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cmch//Mir/h/Si6gPZrWsquSHLQ2E9bsWSrdxdEbX1E=;
        b=uUDZGInlJdSy5PUjYm83WGWKTTnam4CeeyMLDPd02n9ch9dqNd0ZkIqkKw2Ma3+HYu
         xAOKS27MU4v7NBIX/HBDtsDEVxT4yuYa/sgCZ9Ab+blR21zClDRKbq9hxC9eZ5fHYIjn
         CRNwQexd/kk7+9NqJNnQf4uytR9Y9PyYhVYnn0DAxg4UND9ZWgd+39YlVfkls+5D+yFM
         HVBMCpJc2C1wgOZFA2QophxHmnIho4t5g6mX7lPoAHLa6zUYfHqFvCwIV9hpK1PsRrzk
         mymI8JxROSjykRBNNd2u++J7x/pmHsiC+SrdHapyyea0wQM64TSsNpqv3FQ4MsNxH9/6
         emUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996949; x=1797601749;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cmch//Mir/h/Si6gPZrWsquSHLQ2E9bsWSrdxdEbX1E=;
        b=NllVK2ZWMulRxk13wCpGAETHxq8hoTlaSQnjNpC9Rv6dNZBhh22v/eaZNGTY8Aijh3
         ZqVyhppKoxKZbvcG3NLd6Qbq5K5t8k38AG1BbYXiwj8jc8V8QmyDqn3Drh1pzr4Ys0Zd
         XIUYEQxkN1NGXhV8UA69C4GXQeTVXxMvl4TBLEnjNPj4f5R9grTu/CTZuvUENgcAlvNl
         4dPR5peVMSj8O3NQkSmIhxE9oABMc3voe39cNXETCOgPypgOGOPKjBmCweSpr8TJnDsn
         HF6AX1UBgfArojsaRfQMfWERbytqTqcahXXbKE+0vXERkbqZQfB1pHxNi8TsXGe33Ly5
         ZVjA==
X-Forwarded-Encrypted: i=1; AL+hErGiNYTvDyZhiE70HFx4tIrL5YYyxgtd70Va4gTXfYU2UN07nBpxKIvpXeAR3vEhziVyMFBeRRpJEw==@kvack.org
X-Gm-Message-State: AB4q+uG+mrXzYGKEtXXrjNuLXzmfRLF2zOe3bKiDC6WneDkpflIPo1LQ
	wmSR7CWBANtYmHUaHSGMnWEDJNphJzf44qnVnUfHfplhdkmxohSdmDc1
X-Gm-Gg: AZFdTZfumvMfqj13DAlhhEyU4akrX0BLkJQiupIpL8czUQewCDUPlXpc8zFuV3GW9aR
	1sQe00PHMnc21oiZ0U3c7XYECdCyCCfS3HGwMxqmj/bur+qKZcpIx05Fcpv9KIJJ3YCftl2NZ65
	T0rwcVCVNnlEhBR6z9+IB7NNrenRsaP6stQhP9fptivEpSqL6cmjgC1CucF+BIBXnMm0NHD6aDc
	5pu69Z8bk3I8sKg76Ft5w44x9/zyNhkRheHkMJSXEv6iZgUIDcAtgpv/Sbso/Ai+2pJguYwgzex
	3xsBYzJQMXT3kpX5k76AWHpiokcJhkZxBpoGTmuML2zmiQIFv6t3+dk0G8LaY48eAXUC/AADuO1
	W93ZiZfcLELDUgn6ebYfJIJbbAi4TdKeMe3wbVtlr8tN/To92uA3LqRG1e2btb9vkCTXegG5A4C
	bbSjigbyaGUZRiw316KLo+kxJuexpo9/DhzTY+0N6iCIx4vOveXsdbCDmUozNEERgUriFGG5RR8
	QBvVdpUX/5UNAuTOi2/3E9657gO4BsTsh2/bI9eRrw2Z2hkupOexvRXLP3YGMG532MCGm5iamc5
	cp9GOl/VQlF3aqhWcQak/l/Sfyjm5P+AfqQY8LnrdWRdJXpPy5KxBzdxEVCZMgAFNvP64aQRGzy
	sRT7TATeCrzGHfk+RLfSGX1DR+ftZI8YDTsbGD0BYvyKVf4e+zs97OO24ahp4rQ==
X-Received: by 2002:a17:90b:2f07:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ba8350dbmr2632543a91.35.1796996949323;
        Fri, 11 Dec 2026 05:49:09 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm3837636a91.9.2026.12.11.05.49.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:49:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/5] mm/damon/core: fix 32-bit overflow in intervals
 score
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 20:51:46 +1100
Message-Id: <179698270693.6.13241478464934983537.b4-reply@b4>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Enze Li <enze.li@linux.dev>, linux-mm@kvack.org, liujinlong176@163.com, 
 liujinlong <liujinlong@kylinos.cn>, SeongJae Park <sj@kernel.org>
In-Reply-To: <sashiko-outbox-262520@kernel.org>
References: <20261211030914.2026084-1-liujinlong176@163.com>
 <20261211030914.2026084-3-liujinlong176@163.com>
 <sashiko-outbox-262520@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: ajngcr6hxd1sx6acurrme6gt3eqwu9nj
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A63C840009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796996950-785879
X-HE-Meta: U2FsdGVkX1/6uTl7DbMi58flCEFc+mcdPkFrz+lAc9VJTNJd+BXAadlppTWJJ9wVaMeCLAhpYt3Ujtgf4T7I9UGkYjFq6ea8n7f9ArqBU9jsy0AeFErfWcPCQtSWGyWKNEiVLUVDduNlZDwfxT/oPgyJwoMtDuIbRxLmWEHO46bcRVw/to71MC/cAmiioHWNi/z+VrxqmZcWGNr3+RJkVWyuLpc21OOsxtGIMrDj4WxKpIk2mT6IXq9NaylMm2AMbzIK1Lstb77a0YfkHC00kbQ8Rew9yHB/nYGKyLCUmzw/NITMEQYR6bqwTZ0i89SHDhS1wvdO5Dl8gCk52QZb+ExaRTIZlfIgyP+g9wueUp8w7d5CoQfUYdOCu/oP/Y8q/pYmDXU8rqG+1C3PBNQUIuewmLEE2X2gVQWqKcMd+MD2/xkgyh+sXowjm7pSXNQeGHwArQRpetPymODyUM4U88/bOAaYoSQHk29vplFeOSxIEJQCpCSDuzcMS4ymLb3PctZ9s9ZOk00SIKJrs7jCU2KHyt6MTEJB/xR2n2XqUuA8w6kFKBO5bx1zv+MsUmrItbDraI2fR4jDtGYLHO4ULFdUu06J9ecqSt/QpXYFRvU0sHALkd9bAlp9gGycXMmv7BmmXE5g9cDskiPET+MQTmUb5/aEqqJfRE09ZWjqKRw51YCBPB0BCjrvOdhmsYwPUBMsGPZYX9D3CQ2KgKGlcWpDW5L+wtozgYYw+YtSfKoo+PUkimiMkpaHLhL2o/hXTjodiW7rS3dLj5U5VeyGfXECp9MBNhT4Dv2wMPJEo3EtnGuZtDq4hwiKE5DUx0Cx8T6bB9ahxLywSnr+EWKrhqz7KJri6kJ3msYLcIt7oypU5n57FAmf6IWFRqTP/TGk1Q+Bxs1Awlt4krPVPr/Bi6gU9TPXPwGA+xGfzK104vcPMhpE6AhGl6aeGso+kFz+TM2ry7FSuiPrCd0IaEZ
 Apn9IFye
 aQRP9gxskTZcTSnlt3PDIRcbxY9k7RR25ubV9whGy1JjynolAKjZZH3vSXKWiydyItY5439rspS8Eylmm4Wql8/LBiLA07uILb6tq6MqGn5DiyGfPvWknsJLh+uHOIs0izljVW6rcLUi6EWQVkrn65iSV6EmPb8OJU/5TA7WmT8moxcUbyTLLvOYI2ygKWd5mTPanJpwzt+VhYOkyyKc181cb91XUWasQqLJ1Ba7BP+6mQQj9k+mXqhHB1Goj1hij/nkpqRJjSgJjD6V2WrmznHLXQ32CwwfO3ygN5mxeOJ6moXpxPyoYppBQaQ4D5T6RpJHwrKH1CrYrCNFlewgZAze3KMNWFyUIbYTVkltI3y0ExvC8eR/AkM4MZ7Bx02423wHjKdLdrsYPHakXP/KGpOqpnW/opa8Gah5t5hv0CqF3NeI8uedpp1kiqjH7TnPreM6ZWSMJ4jGS5iS+99yz3nisRXP+AhDjxgpSa/NlHkwBfP61wBJgFTHRabi6bCYlbp1WaB+ISAfOUcXTQnHD5/Nqvu42tbhXqgRSquz0dUAdhY66czDEvIAM95xab1cXfVbZS0yuh4rNlI7MKHcumHpfuyHpZnGr975f1QE0ZwW21BXPgFVjvjnW4hnuTg5igXYD9am51wRfb8SL8mJJy6PUquzZogmN+MJfzmg7X61uqP1pCRW282zn2A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 03:32:19 +0000 sashiko-bot@kernel.org wrote:

> Splitting quotient and remainder with div64_u64_rem()

Agreed. Note that max_access_events * goal_bp above can overflow too,
e.g. 4 TiB with aggr_samples = 1000 and goal_bp = 5000, so it may be
worth handling that as well while fixing this.

Thanks,
Aveline Noir

