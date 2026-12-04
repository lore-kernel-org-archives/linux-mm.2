Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D688606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tS6s3wLx;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=ipMwziid
Received: by kanga.kvack.org (Postfix)
	id 92A8C6B05B1; Fri,  4 Dec 2026 11:22:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8DA3C6B05B2; Fri,  4 Dec 2026 11:22:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F1C06B05B7; Fri,  4 Dec 2026 11:22:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1E7E96B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:22:27 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 94F0B1604C7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:22:26 +0000 (UTC)
X-FDA: 85506818292.27.F034124
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.75])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7BD1E18000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:22:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=tS6s3wLx;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=ipMwziid;
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf16.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.75 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796401344;
	b=vBlMtsTDNzSMsYXAcUKDXpweC47yWTmIcG4hZVbUZOTsMmQFv05egp3jD7ZSvNbyQ4q9cG
	g5ZCD9dR5bMu49UqOjfzKbuncs/oFQX2eEHVPVAzeOcocceCeJHqO/TposNpZ74ecC1H5t
	OB/lX0P0xchIm53Vee6bTD7ox88Vc68=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796401344;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=00VTiXQsl6Wlw6BPWtZPNDRE6ET7aFG+alsPR5COJtE=;
	b=okVxGalrYDsuWN4flD1d4WO8P6BPlOtB5vSA10XGndtaBBHBGmM1wSHeSUGgOvRlfqiPqz
	932aS5aCakC3GgimcYob84mlgnANJKPaSQxi5/JsPtVNn7yDwgWwoozxPXkC2d/MnFNSZ7
	RQwZf2n6L5HuIi6LLkmLQMi251ethhk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=tS6s3wLx;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=ipMwziid;
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf16.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.75 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796401340;
	bh=VCAA7vrJQTAVoWX2/Qg+dKj3T3jiG8DeQ9B6FBjiYNo=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tS6s3wLxdOB/IrxSkVuMJmTLgBOVhBjWVhBBTr9F58mGCzNvkD8Pp9Rn5TgB12PI+
	 e4n0YmI4nnJeK2aZfzTRMbDnegdYhjaHjbRe0/s6Ch0gLWJqI7C6EJGioMUxq+hHpO
	 zBMCePm0NCPcpCWnoFwx3G1FCWpTlJT8SAdiTE9hlQ4llxnJTAImX9FFc4uI4uEHxD
	 J7OkeZOMK1SmfcKYTHf18sLxL4envR1PhC8mDLDbToTtVkJP1yWyWOOHLhD7BZjFpD
	 YTzHIWoXsZUzUdBlvPUmIw4aGGjM3wV0FGi5R+EOt/5nfKXk65+N4AxYvdSAXiMENy
	 r0jsfbE9qAVTQ==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id 932v2FPQQECZRNf4aV1Oag
  for <linux-mm@kvack.org>;
  Fri, 04 Dec 2026 16:22:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796401340; bh=VCAA7vrJQTAVoWX2/Qg+dKj3T3jiG8DeQ9B6FBjiYNo=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ipMwziidU5XLQvIFioxtiPmD6Vp7InoE25bN78sb2HYKxWpAsreIheWqXUkNREskA
	 Q6F3KYQntxr89vNXy0I5ly/K782awAbSVJuPPTAla7taw0otwAh/HrdcFYC9AfxZsX
	 YNmkpr0pCYRKkXv846MTPsRClgtMAuiyObKfeCR53zb6KCdtZF8d5hkUZzZdjmVqDG
	 ST5pcH0q8ZHYGXdmY/J/nfWzYGp+WSUVvrHjQZXi0nhzJ2B75/jT3KLzJTovCw90OE
	 m7lnUGHeHgiAPsm90VRMH9pyR3StExKwgLT2EL3oXg5qg8lU/pCpe+7pjxSJnLDKKV
	 xxJanc1qpTyuQ==
X-Session-ID: 4Mp2W57WQIeeL+xkbUJv-g
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 01:22:20 +0900
X-Works-Smtp-Source: gdbrKqMlFqJZ+HmmFAv/+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 4Mp2W57WQIeeL+xkbUJv-g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 16:22:20 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Quanmin Yan <yanquanmin1@huawei.com>, Aveline Noir <jm5905938@gmail.com>,
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 damon@lists.linux.dev, linux-mm@kvack.org
Subject:
 Re: [PATCH v2 0/4] mm/damon/paddr: prevent address wrap in action walks
In-Reply-To: <20261204151755.582087-1-sj@kernel.org>
References: <20261204151755.582087-1-sj@kernel.org>
Message-ID: <179640027323.1616253.15840107925779563493@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: zakb457jg7ug1xdoq5kzw37axdzri7yd
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7BD1E18000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796401343-403170
X-HE-Meta: U2FsdGVkX18mRkTQ8UWl2ZflUcoRm5/rUQYNta5/Uxw8NwV8XO7IhqYrLDR92sx9C3kjN7gQ60gk+bA4auNLoh0xskaAOwBpeH/W+JE2Fui39vBJ//FqXBcMHGfYrrTXgG1R8Q0RVyBqV7F4BVUePe3uZ3GgvT5DA+K0wenInxa2I2rllRnI2tCQwyEEK+Y2BMR8n0D8pN/TKWQWZb+52mkwvv6DnhrW5H2Ncm4r7XPeJEV+6e6Pw76gpg4BBpZIZRI8+GS7kqFuVB80gdjkRDGPLJ6kJyRlvHQ7i47sSVA6U3GILAKN2Y1w1eNDONvaMTII03w+IsNkAasEO3vMKJiv9q08XqLtzZk6gP/FIaOatcOvFbLl9ySZjwYDrCAZ8o687ANjeLUYAUhWpLHFHlXSasDV7W9a6BMdpTzxTo5D/VlAX1kc75dauAAbaI6Hn0w1ecKtf5etSMMlnwWKMzzZ4WHIIGK7jMg+FGgCw/BlgzfqzI+5zem29qBsh4neSZNCFETpZv6mV5vHCoXl3mUoXmDH1Ovs3kUvmuer/5YfjdIcZuGrOgGBX1/acdXcwZH9NFNVJGEVyf9600OkmfqbbgzeWDCCttjon19DSmgSRaC86vGSuwfexgzxDD87TH6gU32FcAzEwWXU7NCd9S48w+7AeBT+eRwywRzNOc8gXwNg/AtQPAQhJMdYg1fiTd8Nhsqbl1rbxiwj949kQiS6nTYontFrRLkmIFHkWwjOozPBkX3Z5VdkXPF48ISuE8DMlg/fRVuzfRtQ15PKgkjX8PWfgxO8af8zpKy1h9NlJSpeoZRs9QMMi+eMhSikzPFfQWI2ADmBbY8zGmKygu/AvgkyQEzYqMBYqQP8q/qgXfRorM+TKy6c3XgmtWkQujcXaChrL31C7t9+FHbK5LEaIv0Se8UnMlAiu/IaS+/kAa6E5PePoHWEboo1ILNx3F1xhrVLFdGz364aaY7
 +C88NkYB
 8HdD02+HyAO7HJb6OnLUhH9+VMoag/22yDsJzwPGJfpT+nqkBuZSqBMyqvCUyAv/Hi1mUz9Yw3AFqHsrec/tDEkdIeJLDGUfN6TvfbmUP+OHxYvej90k5aTDYkZIWXn5kt+5CDHk0/4J4+Ps+EFz1RotI/nAzvBOYLY3oZFGwwYCKfRQaa+/vhbPIz+xPVNtUgenj/YmQQfrAqCRAnIx3ZIa4UQr5L314OBcn4P+spIz2qcKjP1/uKxLookfBWjKmq94HY+WNO6odVbRBglAMXpmBG1A/nCJG6fI3B8dDPkuc7sk7t80rQm3szncnylKVN+Xqfeffg0OfYk3sy0ZAbEfFtl/SqHxH7UI3YKjcfz0F8/7QPvgWlSPUlUPIVa89as83UZO0RtgCSEZgUXNAUUifPbJ5pC/kRjI+NJVa6VSnMg7GJda7SMPOBj0aWmL1yaWMGciew/hOzWyARzupGVoowRP0wzenVba0+5AygAwJHuFNOf/OR5pfMyzL0n/rceLUt/UeoV6iWbpeHfxUd+8C9punEmzAj+C/eVyPApRXkhkKKfnENgjKXCFiDV6yICsXD/xuqMRCjeOwbkgEpshL4uZ8p1a+EVjLHGEuK1IdgmE+rkX49tOjil+ZkArCWvrljVZtwVFZfU5c/RfT4Yf743OylH9omGvk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

> Please mention this is not just one more time iteration, but could be
> indefinite times repeat.
>
> I now think the optimization is better to be made together with this
> series.

For v3, I plan to:

- hoist each converted end before its loop in all four patches;
- saturate both PAGE_SIZE and folio-size advances at that end;
- restore the impact text, including the indefinite repeat, in the cover
  letter and each patch;
- correct each patch's Fixes tag and keep its stable Cc; and
- fold the endpoint optimization into the fixes.

I will post v3 after you and the other recipients have had time to
object to this plan.

Thanks,
Kyuwon

