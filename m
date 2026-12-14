Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14758606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 11:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXip3P5r
Received: by kanga.kvack.org (Postfix)
	id 1AEBD6B00EF; Mon, 14 Dec 2026 06:38:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1600B6B05B3; Mon, 14 Dec 2026 06:38:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04E586B05B4; Mon, 14 Dec 2026 06:38:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DFB496B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:38:27 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 75BC2120339
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:38:27 +0000 (UTC)
X-FDA: 85542390654.28.4F19102
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id DB2571C0014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:38:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kXip3P5r;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797248306;
	b=OjsKv182bbF0StwdjEr2nKGkRoTmNQOsAeGrQ0ewSOnGqa/dwz1sNl4UYVAHG1qQzPr+ub
	ODeNagzfTdVQQ8xUMC4EeV0Ay4VUHY/drEHkWNVrqcg/p9L9b/s1dPLNNNjz0y8adjUUos
	6H1F3hlL4sdOh2PS8WvxwHy/OBnxC+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797248306;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eH+1EkzqCmVwRa9F9HJ4r0Tl0a0KgJponcdehnea/8k=;
	b=KCbGXtEJtuRPcqa5wnB2mn1OOUu3pgAxNA0T5CMM3GV+vMH2eX++dAy0UQBIC3YZJI4JJw
	dLuTV6SFyLMWISdOCJnHQVj6Ua2CfaMExP8mYMxp+o8YUfABNJ0QWV5UkD/nmbeg0+z+Yl
	pjzkRZyjOk/RXxOJkxTFZ5LkpfL7fmc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kXip3P5r;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 525A4601C2;
	Mon, 14 Dec 2026 11:38:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DEF01F01563;
	Mon, 14 Dec 2026 11:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248305;
	bh=eH+1EkzqCmVwRa9F9HJ4r0Tl0a0KgJponcdehnea/8k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kXip3P5r1rDHf+D+6dF4goSJy+Ga5Zi9BHQy4nDTZJ6xAtIE0aazI36CJHT7ZnXpE
	 FImSD7t9IlpOCcNLpvTYJmTP9dasbb/DKlNLQ2IEuybao910YmIu5bGROml4CA/QGF
	 w4c6IZ3imfCY/aDgzSgFcpdZQD+YPgNoghRc98r/k8aZY9X/mN93SiKB1wyShy8SDI
	 9a5mKLf0pneWwY/mTblmWFmOutH/vrNIv7Z8u8w+yAHdfMwYnaT8l5H1jCGOgHGptS
	 CE10hk1NgkE2hQrXBjJHJ+I/GKC/Zgw9dAsrJ6GUh7x6t1tc9DB7r3giWA5Roo8q7z
	 oKYfa4XNtFquA==
Date: Mon, 14 Dec 2026 12:38:17 +0100
From: Christian Brauner <brauner@kernel.org>
To: Sourav Panda <souravpanda@google.com>, Jan Kara <jack@suse.cz>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, iweiny@kernel.org, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
Message-ID: <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com>
 <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
 <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>
X-Stat-Signature: faepreamid8cc1znktnuay83yxzd7ukf
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DB2571C0014
X-HE-Tag: 1797248305-745572
X-HE-Meta: U2FsdGVkX19EEDMFsHSYsRkhAR7lm7fZDCM5aMzCPP2dwW/Mf/il5l6b9Re9CwOjydp4H5Bs4VeOEQuGw2Yozt8ZO8FpGGt94Hk/ao7eqUmKEe1BxdlMTHFiMfvW0/Cq5tfmvlXUqKNovOEXz7/uC9wPbwqLI9NoY5//ocStqEVitklI7nzSSbIZLRiRc737ouWsxMRgFRgzGB5pRvyRaI9a8xV4ltpD7j3InLexHRnBD0WsAMGRS+U0KPnUw5qgLHynYrpquUP2UKRMXT+uZ5Nn6DMVYbqLEf57ESnjyl76asMTMFw6OBBe7zVAX7qgDWtuLL7x3ow912mfgzWia5QAd1PYdH/ipbLn/3cXKNny76MXnb2Q3K2S0Y6FAjxlB8K8lviZyUBC0VXhTJaTVNOA61A3g1Dq6V7mYWEwqkm3hGtdVMWj6pUxYGUEeddkFDoiktp85zp2ncS1mj/9jnHV5iSg8S+P/RPZxTfCW/dA4IglNU5vDP3qfHPYvX2TRhOff4OgNnazcPMTAxD4z7h+e1wXHyZUxoRA4Be61brkus4/ikwrqHt8cjCOLr6vw2v4FDY7v9Su4TnW7WBfgA78bSbqWHWzCI5j2lLa6TDTA9B99okzz+cLC3SSL9yGaXBYzn7K2zFvENOO8Ndw7thIAJDmNCOrEkqsvj83b4cLp8K7+AiAW/xprnEU76/jrdYNpWVLFUwXQurUENyMeNQ+Ff8wSeNfNiOGg9iNreVQgTjR1cwBajAqPOcUfl5y4hyrL9CZIfrV6rVcPMFaIewHcfy2R+MP75ERD+RhU/JTgRjLF84JsNyLKJlxIeUyu/c9wSuZkVyfoXK+vFqzdAThhXt4MxaZfoqYAnga/tzeRTnxzeg83MgubD2S1aTbUBC5pI1wuxAIsM4kbAaLLqWTKqbpMwguVm48P3uyQuvIaQ06pTz3LaNuWuAX7P2obDxUxCmnDdq3Pklwg7n
 WNcE5Y5P
 HC9w0CsMaFRdWBbN0RS7S9YB6ximIPUtXDo7vFUxADt23Y+QkAm51Cx/k9BNAvLMmkNSHJnmX+aIktxPRZwBhK/a6CVTcgmIGUdh38an3GYM72V5h4CCoLxW+moBasxxrQPaO+r7qHvhCdmcGJmHJgYpxixP7jjYKDIiC4c6Yb4Tm0z87Yq251VAwLsIqEaQCMHrDejSL6omfYzFWpPraVxqZQ4nVD5FKEOvmg787LEKnFQyueyGFHE/z4mAZuMZuRmXpsXsfMadYBcCZpIjACYVTIN3+h6bBCeRHvk8RZElthDjdJVKwFjtm36PNhkQjsZhsjHrJOCg+1H9uAb11GP3Ns2vZ7Twvwk4C1JDuBw4JZMZszj4cf+HILli2d98j3Lmj7BX+q6DyLrmrXPeubhGPws5nT+0w8xOAFgarW7RBOoWX/kZUFeoAw4G+mimJXfHubjTNVCIJIedj3fReW9lX/UpHLXzgXFLurnIEz+pvbvRTKWXU6IZ1rNNAHAlb9fbW/PEB6okoVbDN44n5v8D6dTh5kWK/g6aq5VXzL6qZRXBVx5GtFzwAS34zfxw3Tt85pXiigkLy2l01nr+bIp21EvFbKuDQ3ea/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:08:28AM -0800, Sourav Panda wrote:
> I was trying to keep the errno unchanged for existing character
> devices, but being consistent with block devices makes more sense.

I'd keep what you had. I'd rather not change the error for all other
character devices. EOPNOTSUPP might cause userspace to "emulate it" and
that makes no sense for e.g., a tty.

