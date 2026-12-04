Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96361606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6FV/aWY
Received: by kanga.kvack.org (Postfix)
	id BBECE6B05B3; Fri,  4 Dec 2026 12:13:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6F656B05B4; Fri,  4 Dec 2026 12:13:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A84D16B05B5; Fri,  4 Dec 2026 12:13:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 82E756B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:13:46 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0400B1A0471
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:13:45 +0000 (UTC)
X-FDA: 85506947652.20.35915EB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4995E180011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:13:44 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="B6FV/aWY";
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796404424;
	b=X4fviBlUkT118UmXTgu3uttBUkWB5T6CrNQpH62YstRJHC6A69Tv+97gEP4tg7rGIRJskO
	snNVzsg3kiZ9Q9pWXFIylvMk6LjQCA+k1I1BrelBy+42RwWlcpMqd6Xt57uiRjupjkeG+J
	3VNa3uClXY3jkg+sex81ESJ9TnF/jWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796404424;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wHFWo+abXpnat5c94rBAwOiIwK2Q64TbfOAODqweJ4w=;
	b=uMsUnwPYUFBWWk+fTSK+mkwDU4ieYejW5pqBF2LUEpjHwWw0z7mP6tI2senEdYUDd4s4QS
	quwnkznvwFWzIXJxWLUHgm8sVzisO/cH5Gow0n5v+8Q7Ve+a2o9qjHSdw1r0f4Y7D/Nvan
	QeaJHbou5Y+eOUoPzpwdJ+O0WHrgT/w=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="B6FV/aWY";
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 761BD411FB;
	Fri,  4 Dec 2026 17:13:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E6F91F00A13;
	Fri,  4 Dec 2026 17:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404423;
	bh=wHFWo+abXpnat5c94rBAwOiIwK2Q64TbfOAODqweJ4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B6FV/aWYi+D9a4Ex8VS+8NOLek0PdWUpzXgvn18UvxoSNXi0y43b/iUYseHQRgfqp
	 fKJWiCwMXeUelfc8ZD3SlUawJsg87g5F45SYouUJFKvHrWPUm+Ih+OK9meggZYFFfa
	 55fwWQ5TVt1AsLxQ3yNaqhVhSfBEG5g54WGUcexJftgyGMVl6G2s3WBFxq1+nA5Hzb
	 UeZ2vq+NC8AozQux4OaRH2iC1x8dhxvLpg96A/bpqi9zqZNeHaY+C4ecpvDl9UeCDV
	 axgbTUU4VLcYotvMoYsLUE8C9IkjyHJrR9eBjsCP4WdQ21PwmU0W9ZGO4NSG80aiWH
	 ABg93GYl6fB1g==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH v2 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Fri,  4 Dec 2026 09:13:35 -0800
Message-ID: <20261204171336.237327-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179640027323.1616253.15840107925779563493@skku.edu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fhhkzz4k39r98gtrgpoahusxasm4hjci
X-Rspam-User:
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4995E180011
X-Rspamd-Server: rspam01
X-HE-Tag: 1796404424-599566
X-HE-Meta: U2FsdGVkX18A33YP59ggPjw2UhsUiL2HxezXaVy7Ma0zk2e6eXrUzRjIq5okpUvHGnG/pzXXJl1q2aLTTgzjxjRFO1oTxHta2qqrxLydtEUj17SJUQWpyboddOOFry/5DX7VYbSMT26T1nqkIto6Jbsk2ve8y03LeSgdwuxm8QrWTdOQXs/BodRW992brOAIpjaqkLMCF2vv3pvQjm1chCc3IyJTAT/6K4HWiceSOpTQuNNyppqTpiV04W2rlimphVXpPz3wEZAnzFFna9J6lfu6UmqVKTZhH7J7yw0uOICLkS6haTTHuMDKPI7O0xo9GKFMRZM5/E1zH3o30fdJkmZNB1NTbW4/t68OkCEb8a5D+43aK0iHHOSEPpXsH9NS+knlTPkSBXTWz5xVh8a8E1UoR82IbEPANHfHzFZGan1VozfFvWP3KNVR90PAVLJLCbo8AQTbarJAPkbexbw8iochQ6Cm+5nVVJdhVPI5yom3p3iPuw8eLkhrgrDx1OR2kdjnCQaqL7AldBRVjhBgpNZrnPEUUgAbKst1InT/bULgxxxN6723r6L3f1KWjQ4FeI7GFuTTZBCHSCmIc3Hd4Gi/lk3YyU1UsmufEMO2tNpKrQhfns/OOzyAVJYcxR6pKxFr+FFPKT6FWl7dfRzG4SwOMHq0DloeeVA5GsHdhXD1EVI4LyBm0aVnzK+rRobSoVP2tS3tZ2Qwd1kEmeLYTn+Oc6DAejjCkGdUDbtIz0GiGuddGetekpAV0Bv9j6KS0b4UmQoBDONRyL/I4b/R/qfrgOA5ExzTmxqkKseY7XuI65seHKHvtZQTuwXM2CUWkgbLBu6cQ2xH0DFRQ83X9Puxr8d9ck8W1NFuyu+B2CqzTgh5/IXvxAAztP4wdx/QC1gWDqXFIIvTxMjwRZTI3KDFP+mqhkdjvSXIHYTw0BdcvqRIvbAEbbT/Jl/Xa3/INqLWUVh+b0h3EOloUZq
 ZBB3wdbs
 dXR7YaBNx77s2GXgOI9jZ60L3tLVKubUeKwg3/1RVInxbr69VOtUtF8K9SWlVuHwXZL6zjTrfTJ0KaAV+HZzSOyt/2rrd9/p08iHD2EKT7uaKN9L7akC5GQqwBWlFwDpmBoSiVPeFUozm4Gey6boceWdI0Lv9qjypFmJ3eZHP3I4f2SmH144kC1hWiBksFJhKbBv++99QrB2bKtmUzqnGxuQMLTmMCR7QmHZkfDA0q02TGfV8N6nMUPEWqkVpcucYvB5d0WJL9cQjSBTBjuYWCSRdbb0PQ1NX8Bh9kw9xSfhhn8ncMe4q+bvJRuB5iGaH5ARK0QcpWl5b0VQyHUeN7KW2Le4vkkokrY+9okgDM+Nmg50JVgZnUT/b3cDheXEzrKHWg1XXKqicY6WhNDncyC1sCBvocEoRtdSbp+INAmW3UUv8GDQOhX6U5A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 01:22:20 +0900 Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> Hi SJ,
> 
> > Please mention this is not just one more time iteration, but could be
> > indefinite times repeat.
> >
> > I now think the optimization is better to be made together with this
> > series.
> 
> For v3, I plan to:
> 
> - hoist each converted end before its loop in all four patches;
> - saturate both PAGE_SIZE and folio-size advances at that end;
> - restore the impact text, including the indefinite repeat, in the cover
>   letter and each patch;
> - correct each patch's Fixes tag and keep its stable Cc; and
> - fold the endpoint optimization into the fixes.
> 
> I will post v3 after you and the other recipients have had time to
> object to this plan.

Looks good to me.


Thanks,
SJ

[...]

