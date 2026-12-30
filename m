Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B1EB606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 07:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fmap.me header.i=@fmap.me header.a=rsa-sha256 header.s=mail header.b=jj6xV6xJ
Received: by kanga.kvack.org (Postfix)
	id 7E8C26B05B2; Wed, 30 Dec 2026 02:28:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 799B16B05B3; Wed, 30 Dec 2026 02:28:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AF1E6B05B4; Wed, 30 Dec 2026 02:28:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 462996B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:28:30 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A24EC1A0AD8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:28:29 +0000 (UTC)
X-FDA: 85599821538.07.11CD688
Received: from fmap.me (fmap.me [51.75.121.85])
	by imf13.hostedemail.com (Postfix) with ESMTP id F2B4220005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:28:26 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=fmap.me header.s=mail header.b=jj6xV6xJ;
	spf=pass (imf13.hostedemail.com: domain of ab@fmap.me designates 51.75.121.85 as permitted sender) smtp.mailfrom=ab@fmap.me;
	dmarc=pass (policy=reject) header.from=fmap.me
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798615707;
	b=VYcYIJblxrNoU570THVtAhdc6Dko2WCYDiRKV7i0N9ZzWxXugmkOQXmuNV0YR2AV73EdQc
	iRbIZTrvfoT/AhmJdOCzKgKTdQnXPBtJSYlSCkqhI59exBiDWIbQ3m65IYzWbF9+N3tZC9
	lscnZeNFBm8mNENIPuwbotzUWlgAD7A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798615707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rosieuXHEi/1LEo6dC5F/1miCR8hgiuOTM0mEEo3uhY=;
	b=ltrtXSPkLGOuoIbibL348jHkM12WdiPkUNXg/46FIbYUV7luK877FSI+/6vM4SVET0LAvk
	hU6ikP/9WRpwR5z/rqdP+6IqH7c8TRxuBHCzTIgWD7laM6TCqd7t8hlrELBRcCJgNEEJPv
	N4K6IaIIx8clasYPbQ75LtG/RBUp1BE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=fmap.me header.s=mail header.b=jj6xV6xJ;
	spf=pass (imf13.hostedemail.com: domain of ab@fmap.me designates 51.75.121.85 as permitted sender) smtp.mailfrom=ab@fmap.me;
	dmarc=pass (policy=reject) header.from=fmap.me
Message-ID: <d6f6618c-42e6-4976-8366-2ce111166cf1@fmap.me>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fmap.me; s=mail;
	t=1798615703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rosieuXHEi/1LEo6dC5F/1miCR8hgiuOTM0mEEo3uhY=;
	b=jj6xV6xJExfNvpHdz0HWMmi3DZX3AGzf+1BStT6ENq3qMQCasM+vJP0EpGZxu2+tvVYiLT
	WhgU7SmMTbs+1pQtbntSYE65j/Askao3P20YVDqE6rnxcHDh8jzyrBp9r2CLKKaz+iEbZr
	H4o4cwAZV4gYmg/vmkLM7Vkn3grMuag=
Date: Wed, 30 Dec 2026 14:28:18 +0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [fuse-devel] Debugging a stale kernel cache during file growth
To: dorian hoevelmannn <dori.hoevel@gmail.com>, miklos@szeredi.hu,
 willy@infradead.org
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, amir73il@gmail.com, shawnq1@163.com
References: <CANNEG3VfEAuGDUk=pqWjLKSGfieTr-WV+G6L48F4FsZ_B7-B9g@mail.gmail.com>
Content-Language: en-US
From: Nikolay Amiantov <ab@fmap.me>
In-Reply-To: <CANNEG3VfEAuGDUk=pqWjLKSGfieTr-WV+G6L48F4FsZ_B7-B9g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: F2B4220005
X-Rspamd-Server: rspam03
X-Stat-Signature: sfm5tg368xy4b8hirqf8zf5ujbjbt88o
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798615706-340472
X-HE-Meta: U2FsdGVkX1+eKSMxll2EGqP05ke4iupcTa+6Maoh13OZ8LEFpFZK57nt0qJF+4w4iJPJUFnFqEJak5IVaXVvCnVNzPE0q1FqOc14xotH6DUCY93Em2LD8NjHUDPLfDMpgEvx4+hziTA+DOY0jEg8R86CcZTt6IoFNI3bj3UkT+HeRq3l08ZZV3kjq710OuCMi5/bJAWvAX/PD9VmeKOA1RpuYpsDSCuTskke8roX6eLU4gLsP+pqRGhrGb/esvNRIlWBlBfbguubDwtxJOw0lg5muGge2fi8/T/W0Njnx/FFPaMwPywP0e7OkMK9h8Qgb1hQ8hyrT6Dym6fsgNA4TYVDeSKOOm0ajgcOmgYHzWCasHZ60ulBCjL1eUjWEYox2BzZSr4Ji9kimvMzsnrCSKnmJHmHne6+7WhuarDK7Hui2I93Fyi1fBfQEctdx/u5NARVBsJP7FDw44jVXvhkEzwryNxAEQj7kwfXjy2QBm5aSEzijRI0oWeonZn5MY5znkwCRFX66yd0meNy8JvczdLgdGRNU72tDygFK7jwL3/kPtY8ytMtmZmqAt57dkt9nCxZHD463OtmP03npR4DQ9WAfd2fL7GIuzQBxCflEoKU0l+U3Ym/1qZ4stflauDG5ukn3arXJWOC2PB7jUxGWZUG+BDZ8+k9rgwhqaCmjCTizWvu/9CIYwZk4hVkS2GHGbAKq4LE2LdYkS+LdDr+7ROZlZmdXoGD8npNIsAUSy+dfq5LqBkCK6OzrPCXXfYMWP9dpa9uSLS7XlYD9xPpahHzxUuMgugQe8GDr6XzVs7GBpyk4pb2RweVUGbtVxpCYSDLfsg//Pf/uI/Ywc2h4ScPfgBU3bz0WF/k/cOhxS6ghisLDE1rTGZ37XSbDbOLLkZvwk5LhPIojP7Yqfh6d1C+MHHH+zzAfwBjc+RSmSxNBGGZcrW/OkVaMwfAVWptsMEMJXYe/Upcroju3fC
 c4j8rNgP
 5QAx3q3um7FMIzBUMDRREM31utj+xfKWgBaLmTr/qI6mSWVcx2XtXP/Oo1j0gJG/JUHmXmcRoqxBeLPBkaiiw5IyEY6TlvzVwHmgi+QFCtd+op4PAPMZZSn/p9LIC608z3pze6POzF7sI7dueFYNXyK+Yn1cn2uNvNiWUwxnJHHdkwbE7FKGXrhw1fVjsskx04PqL7m0kW/GJS0YODnPrgXzCjRqwSe/PstOVRdtkC/x9ohAYYjWZ0pHT2cbE3E4X4djx2O969J2HipddGKuqS9SK9VQ7xtcckXYWzC3cGT5vMcbtfS0E1NnfGoWZscmQadgaRok054Qz1Ox+/7b7xUJkJIN4wShoEeprIeKMBSagRsuPTtaXAqUw2viEL5JUhytAyfrTKvSAkPclVGRvKL6SKua7qa67b/Q8MNMdcTz3vjBeTwi3F7X0rVD5X2+Cbg9j1wr2fjdR/yXmQzKgIRsQmCUdgYUPlj0EcBQI9ICgw4uhICFV8h1ShZWMmSn+S1gxRoMQCn25Ak/AWPTioiabYpLf3ffJmsflrzx8zAZQNxk/+x92FOJfiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/27/26 01:26, dorian hoevelmannn wrote:
> The change in fs/fuse is close to Nikolay's patch from April.

For what it's worth, my quick update. We can indeed also reproduce this 
issue with mmap→fstat (https://github.com/abbradar/fuse_growtest). I 
have an LLM-generated fix for that, but I didn't yet wrap my head around 
it — I need more time to build an understanding of how the kernel page 
cache works. I'm all for pushing partial fixes that at least cover `read`s.

Nikolay.


