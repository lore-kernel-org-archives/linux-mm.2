Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE951606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BZ+V/l9I
Received: by kanga.kvack.org (Postfix)
	id 84F236B05C2; Tue,  1 Dec 2026 00:42:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FF806B05C3; Tue,  1 Dec 2026 00:42:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EE626B05C4; Tue,  1 Dec 2026 00:42:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4EA576B05C2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:42:58 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CE702A0D60
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:42:57 +0000 (UTC)
X-FDA: 85494320394.04.ED4D924
Received: from mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5C6F240007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:42:54 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="BZ+V/l9I";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.107 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796103776;
	b=IvYkk0wmqPTf7hu9ipG+EmTAHO88thDMcYe6GqxHP5wKYhQ801j60NL117BNVkgGAuMm64
	bkLwHqpUGpWhkBgeA7b2qM0XzuhYYBOP6QX0WZ6m6G3diUvVl0Id7nz6b7XvA+urS1ttW5
	+xjhSt0ypKZjPOR9jc17ghg8cwhIqzQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796103776;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sgXY+FsNROCjBCJxE4rEas0z+RFHVuAeYP1WE9e5NtM=;
	b=kaoY0eR89ZB1vLOGdDG5/zJBbXm63q2x62S2H24Znh8Auqnb1OGvbdAA5vGg5xCEz1ws0v
	9jCEkBeooyi8PIFol7AYVsWJFdT3ByMJLAWLsVp9x/5gpChrVFdbfb/kGd8xKnahvkmaON
	xPQabMOQzmChaWb+TcpPkuxVWddH9s0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="BZ+V/l9I";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of lance.yang@linux.dev designates 95.215.58.107 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=sgXY+FsNROCjBCJxE4rEas0z+RFHVuAeYP1WE9e5NtM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796103772; v=1; x=1796708572;
 b=BZ+V/l9I7EACxHqWNr7dUKPxUBbx8twEdaIVJ0fS+aDdOuaCe4z2wiuVTsebulnfhD1vDg+L
 ehdJIjAdwg3/L+JxcA2hE9xmISoqdplLh8WHED60vf4THShTA2WKCsOgYvFMv+YRtc24NY6Pqs/
 H1fe1QUCgfHPR16UGoLIFNGI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 76c239d372afc305;
	Tue, 01 Dec 2026 05:42:52 +0000
X-Mizu-Trace-ID: 76c239d372afc305
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: osalvador@suse.de,
	rppt@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 6/6] mm/vmemmap-optimization: centralize the vmemmap optimization support check
Date: Tue,  1 Dec 2026 13:42:47 +0800
Message-ID: <20261201054247.47568-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261124110530.3004071-7-songmuchun@bytedance.com>
References: <20261124110530.3004071-7-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 5C6F240007
X-Stat-Signature: jrc47gxabc996i61b7oujfrzfg357j1q
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796103774-463126
X-HE-Meta: U2FsdGVkX1+OhvkNYpEnpTMk4fURNdbxwMnaUQCbsK1NslBEGFubbfokaUJGMacOQbLatyPJP7QEvqsD/qj6yfGKOVBsxMn68EdlyVk82MJ5JX7Cg2DDw3WxsYns+ICHZp897cGHu0ayifNrj127ObtwqgquvlYWwi1h/HetsIOixTNfu7BuAhXpf/cAUrPEz417Up28rh8Rj5hu50sRuz7IK5dN3GPfkf7X+MWLy5djtCEE2MiwQLvCJ2KnCfLf1hVRi2CXbmP33Of2OslVzLXaV/wU/j9LiHRfUBlhCm5MbwtTL3YnYJc4jTRwVC7BV8O4lIXfEw/6MOckdSbm5CaDWNdI7kINQ9Vlw8+JcDgwyFtQ6cstoUyk8BKA2oMk9QvkfW3YswEjwF0K6ebMK+RSejHXidH+Y+bf30HxKvgz5cyLhmmbaBCflI0XBgxfGftG2EDj4wDfuIKMmEArImvk8H1EexmnNG1nZDHEJhUnIKIXW/uiQDk4okcnDnnFJJQlOs+w5KLbDy2E+VeveLiltCjA4+4jlaDlVXZa3aWrbs3kYic6CvmGLl3CKYb+nPWk0hbDzhTh7mZVeNvdWWdPoDqsRt0vVhSIbBnURTVTEPr5KsZpB9KY1mGvecQXU1p3+EQrbgHW0rMIwLAnKjj+0i5TTJRUx3N1wAPbLdook6XrtYti6avbOx35aY8CLqSqdxNqKatzASkZ0/BbvQvYYXu9YRZxG+JSKGa/f+2KIqLBJGQXXLOEqaPBbt56XXaSaXOIdfIAoGVFoaQGENjug3BTpvpPbsZm0rUQjGQl7z+4BMajouSF4vWpoqWB95tfFU9Kccxh4QMPGiqlNtwFWzecWv6KUG4McAe+ckOJ8tvQgtMrJZspecoenhO+XtMj3H/bQbc+xwgTUQ8Sz+BDnTv4DtAd0H7CJwryEXQ8dRU8hb1OiWwAjd15oCjfPRC109RIQqu826+aAUd
 vOkZz/ha
 b16Qp+dnLMifYgfysLyhkG5XHotkwts8ykZuIPzrbpm6IJmJdQtPhdn/t6idnw0SsCQg1KfCA8E5Z+ntcQYh1nGx/RopuV1S681P8sro2UULfBVPeUad6zZVJEIUvigTJZOnl6daSqxhwWSH3WYcAkCyJXRlA+iBg4NSgaSrUjtiie4DdgvmkDaONbQIjMlKmSMgQ1pjBJPkEUC2ieegS9hEj0JiZOiqAfeZKiRBIhntGGq6Gfc/3T1DupNyPnCjiIxmt4BOjz5K8t/4OUWbzfBiaRx84xbuWkB98j3Z5iIazPEBxouC+pCdmf1aRujwcyQ8Vvbhgp+/jIAu3mzo7GSEnrb71x/JAlosDiBGLIrA1x8I9AcjkkbPkIiDAutsOkCqiN/hyBy00Isadl6D2kvEEmw1DFy6ZKABMb5uBzY/RcYIDkRMEhFhQJczMHll/X1fvHTrPCbYcJIv2RikkKKx+fQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Nov 24, 2026 at 07:05:30PM +0800, Muchun Song wrote:
>Whether vmemmap optimization is supported depends on both the configuration
>and struct page having a power-of-two size. Open-coding this condition
>in several places makes the support contract easy to duplicate.
>
>Express this contract once in vmemmap_optimization_supported(). Make the
>existing checks use it.
>
>No functional change intended.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

LGTM, feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

