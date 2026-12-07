Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89DDE606A68E
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlEYgxJI
Received: by kanga.kvack.org (Postfix)
	id 871EB6B05E0; Mon,  7 Dec 2026 10:20:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8496D6B05E2; Mon,  7 Dec 2026 10:20:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 786C86B05E4; Mon,  7 Dec 2026 10:20:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 507FE6B05E0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:20:35 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D4F281C44E6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:20:34 +0000 (UTC)
X-FDA: 85517548788.11.EABDC75
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 32E9D8000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:20:33 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AlEYgxJI;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796656833;
	b=0CVJNrl+GTlH8R26yKo1afXxfnXArl5MHxYQzNtb8xCBgUfGhCk91wl0bstu9uP32CW2Nr
	VeHYMYs2pz6W9KVy2DQdxdW2rbGnJ9qnGjwe2V1I42gDKxagDR0GFgzimaT0IN7YS6P07I
	O8ylMvbJTTzG1UQLPiixBJFA9zbzTnU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656833;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LnzOotecdgzkbgngNky+bdW7H3xylKDGQ/D87PbYCMU=;
	b=j7UUNZr9ToTRNv9JekbtDwrO8JVONFRPLQxhr+dBmNLnp2BWfYSd6eVhsBFLsDqzQUdgVh
	+jbktZWrVdGrM6llLmjROvFlCAqt7RnWnXp89+w8jRecBSF3ItDwM1VmWg6+xT0VA5uea7
	w9n7JbzHd22QequZwr8qk29GIb5nvoM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AlEYgxJI;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C35F41351;
	Mon,  7 Dec 2026 15:20:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD561F00A07;
	Mon,  7 Dec 2026 15:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656831;
	bh=LnzOotecdgzkbgngNky+bdW7H3xylKDGQ/D87PbYCMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AlEYgxJIzhn+OxHtysTMv0woYo33Y7LUh/vSSKlN61CJpl7m9iYtQoSfvsFAYofyb
	 fT/VQLLCnBMonBeMq3i5qbInfeh9/P/USxX8GZ/wR6Fge7afPqhQrXnI4sUuRtVKCS
	 8h+k5Yu84tiWcNq6XtWW6wW9yD0gwgvpOpWMv4HHZfqhsslCHFvaYOG+JlDdSBQJzG
	 DvhzKFffd9MBwHOSuH+Vd9/ZsopC+tSMr2eY3rPHHzMeLzOkEzcASWtV11GaIOhEpG
	 78jcXo1Hr/Bc34r8eyveLLlkdC+RpwJwhJUfhfS1yNkijptVHE6udg4RPgvOr8hhi2
	 mZ75kHE6OH6BA==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Honggyu Kim <honggyu.kim@sk.com>,
	Hyeongtak Ji <hyeongtak.ji@sk.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Mon,  7 Dec 2026 07:20:23 -0800
Message-ID: <20261207152024.88566-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207151050.88453-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 32E9D8000F
X-Rspam-User:
X-Stat-Signature: h3td8nstmn35ruey3xbamfdwh54rjity
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796656833-186991
X-HE-Meta: U2FsdGVkX18yA5YQ67yH+hYlVGolJMiO4OLsI6dcZisAEbt2v9sie+l4RwYHfeOxneq5PakiX8NAGzxcxviCjvs6GWSo3th5xEjI/kidBUkCZm80wnp9rsKoT4Muy0q+OBhE5YXCRa78IbrQ5K8ESXnvjsu0AGPmP+MctzpypcP/6GRi7t1dAKauXZoqmKsqv3wRhmFRCN3kDGu7cBVTLWA4mv/CNTnxp3F20j379SXovBX21id+eA2ypUDCR/UyU1Gwxyzn0kLaIViusYiBNpGa0hS7bKTJ3exUmRCdelm1RA8cJ5eHfInFlTRB5TE2lqt4qt8lxDnezOGa18gGs9IIj3/rMEsLW0IFnHTO2pUtZ6oE6H2kKHpZJ6bj+wT8+2fYZz/32AJTlbIbZGKE8sJVnjl2nd7VT+nK29gOUfisGC1d5MGIP4LlVBXlwUQBAORjOweQBJXTaJYHi0iasD1rNcXyyQSbpe5z4AWUPppScdvBzzxh3spmcFVfepuXKPSsRO+q2qrSwJCbIt8OjkM4/dauxqyrSEruKqmNrtXZTLlvxFaa9A3S3hACAY7V+XFQOlwnuvom71CVhSHX+7vK1vvEbeApDdfEBvBDDAs9LrnV3YBMQw3hfC1PlI9QF9is0dnhuQ1j5oNbBd4/slZQ6norhUSrDjQpm97IiQIozGJQJWOoyW0ZT9Q74IFZWWzwPZvM76OQTzadMWCDNqw5D/rLp+u6uBHnEWh902sBo9oxFLR0ftUfDV0BV9b6FcHlIAdDEgJXkhttjgsRkEo12Tk4b7JDmwztA/yPnKNVxCOySlSahNTnS15t3DVd/L8LRsLKuLW1v+YNHgPXaMnqRTydAXw0zMeV3BLYNg/SdQbkMJ9SdA8XHYkmszvbMQi6JnyQ6GftwgydkyjE/oAVEG2ZI3hNeF9y4G7F2ZyBX3E3CET99tt6KR1zPaGT9UXhENSR5pxlFAcfPkI
 6SYUCLzY
 fF5Bdmbz57shXFiYzBRbpYmEQUtI+tPj5nPQS0Kp7in9S3GkRL64EisH1rmgtTvTHTuvOk4/k6Kki197cVDNw5Qj1FcMwrDpwqEOj6vbNDLDSYL7Pis5GmzJgtqQw+fbKglQ+KtajHblotQdv2j1R2LUuKyQug5l5KrTwRvxtg16Lu+shc3EK5WVeQ9egBvGh/GXEeK45NmlFWOvg68oTIUTanxDvNHigbnXEpdGtOxI2lNvgsX8R6rJia07TNx0xPtF6kI7OEQmHv8Iks3ZSLvBnu9G08ZrKXaNSqRYstcMNa85ecv9Cb++/Ao2p2MuFOm/b7gFwXY6LuQfOiEDrjzUqOn5RKN1wgA+I+kyy1K6dVTkBDJTRC0UKuk0b3C+pYPdaqyYcjJ/ZSfW+YimzK9Y2wpP+HIGl7BDax16ayRAVioueNjsvGXCZpg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Andrew,


Please ignore this.  I will repost tomorrow.

This is for a hotfix, so I based this on mm-hotfixes-unstable.  For the reason,
this will cause merge conflict with a patch in mm-new.  I was thinking we could
fix it after this series is merged into the mainline, by rebasing mm-new and
mm-stable.  But, depending on the timeline, we might need to send mm-stable PR
without such a rebase.  So, I think this series is better to be a part of
mm-stable PR.  I will rebase this to mm-new and post tomorrow.  Sorry for the
noise.

Please let me know if you have any different opinion.


Thanks,
SJ

[...]

