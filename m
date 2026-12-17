Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD27E606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GeJmVD8n
Received: by kanga.kvack.org (Postfix)
	id AB8426B05CC; Thu, 17 Dec 2026 12:28:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A69706B05CD; Thu, 17 Dec 2026 12:28:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97FAF6B05CE; Thu, 17 Dec 2026 12:28:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 792466B05CC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:28:43 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 39979A03A6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:28:42 +0000 (UTC)
X-FDA: 85554159684.07.894CF30
Received: from mta1.migadu.com (out-245.mta1.migadu.com [95.215.58.245])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8EE98180013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:28:38 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GeJmVD8n;
	spf=pass (imf06.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.245 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797528520;
	b=ZL2YmIf1kVzq7qGPoFlCWx8O5j4IwJA7gHyLLtbe2n25sqa7aWWTldWvuzUDxCbz7j8Apy
	bkYP7mgnPTokvtPm4SXjHPWz9yCy2NSvUpkbaiJm3d6Y1AALrple0Ernep0vqDNa7rDdKX
	xP9oZw5TZlyFpQ3ODeG0hKH2Jx7jgY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797528520;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PIETPk3Atnbui81HmXnwvuNyhhp4mgYh3Vqpxsehvz4=;
	b=1j59JcMPfQcMgSVVPJv9FlTJA5Lns1UxW96bcBEahij4HKPuF6XwPmrnXNLQ0RsZqz8+lW
	R/zN4/kG6hhjTS7g5Xnea6oLKMeNPrT2b+pDQZfACghdzFjzvjJucx85dsBw4a6jTCS+u3
	mX++G9PFoZsISJ0zh019SUYiPHgHIv0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GeJmVD8n;
	spf=pass (imf06.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.245 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=iR0zUvYQTy42tHMuOhf6Oc5/oj8MKjBn2kgxahtu5Vk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797528516; v=1; x=1798133316;
 b=GeJmVD8nJ60l/8NXBPWe5q/BHvSuq/oFjehlFmrzktBrk2rFrI7Zew7pNmIxW8ig23jn7nr6
 sQAPsjzzmjiIfboZUdoijkrhETsAWCW+Q2dPVqIQ4uiCFOiMsz5kHPLhO/U1S4zBKOu4VrOA3U9
 G98IGbav/To1VBQsBSqaZh2o=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 79a7b38db4d8013e;
	Thu, 17 Dec 2026 17:28:36 +0000
X-Mizu-Trace-ID: 79a7b38db4d8013e
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 09:28:31 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Josef Bacik <josef@bacik.io>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Michal Hocko <mhocko@suse.com>, David Rientjes <rientjes@google.com>, 
	Alexander Mikhalitsyn <alex@amutable.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/oom_kill: don't trace the raw value of a kuid_t
Message-ID: <ayQbpVgBT-EuG05i@linux.dev>
References: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8EE98180013
X-Rspam-User:
X-Stat-Signature: fhqtyr93bk7iaygkygri5t1yxqin6s8t
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797528518-543986
X-HE-Meta: U2FsdGVkX19UwVM2fw0+KsrK+nDRW1wJzuK0YxWMy9hrCDRvzvOSZNl+EAH2GjvGAo4pQOLul5OSWHv3YEFpYV76xfLvG1QkHrUFe+653wU84JiT/DD0+R2gOZIPVT/8n9iaW9HoA2uz3nmSg/b2d3CXBsdaFeQr4clQYzOBFZDarc7Y7+meRBRk6aDQcWDd/7It0qFQwJWmm4wSmQdq+RwhSymMUvq2uQFoHpvPNSOdg3b3n+btZREeNRMaUVtRp1G8aoO1PrM5LoDevZoIGn0oyBsEdi0TvCwbApEJue8Y+yo2B7aS0ntEWeue3zYBQGPbWg4Ha0/VZVa+ovnXVyHhGgRBTiP0pL8nUdjXBVZ+RUWX3R+WlYJU7+DfMBZzRoRfgyLjQm0XZs5ekiSh8T4VJzDmD3ATd5Irz+mJYwNSYwM47VtCdrNIqWx7n40qOpmEYfFDsnIkyzZ8Q8FIkPHEKPOvzV+sOxyqTaRLuvJ6Il4We6i3HaO3PT+EqXiCJP6cJ0roNSG1DsOpgiUL0dWONUkLDZMOgmX0TvZ1gr9PlHS2oy6g3MVE1PbelBNCJ1NBY0rdBa9lOjsziIIzezrNC7V+BqIAp6zFkuNo1EiswYEVmzvcIk4wr4DdOplN5MNn7hBZtSjNxx3lr+c/JPYvsBPD8jb5+sBmCo7P5R77OXgrUjLqL/O5i5+kqQopsbx8bIBNxWYf2us+i1yVEwj+poreC+jqJNQDgH8cofFASiD3TEJSwXz/jRuxu5WVZERdpOwKIHDV0YagF30zIeFtIH20q/5EXcOvW9F/if/BP+Euj+lvln7NPbVdE0wyNPsvb7gbCcQzHRXbA+vmiEuor8/H4pYrthW84cnKUB5qsY7dLQAbR6P9JUz4YJQYuXp/i7IFS7/UVtnPylBDDdcS631CP58C4HaGj5iefncpowMHDJdo4r4VL9HY1ngT6hF4zrPS88Z3grq1LX5
 z9fetZ1h
 Ot05sdvhbKimeqjPsmd0ckCeUNw7u6rT5ZqCYxu4QJnrKZ86RjK9vKKVdgYbAAXNpHQovLzmatqPYb0aNnOrFciOWPF5FyH0VI6bBT3m+HdaBEsKgZEbkbkcyJUiA3L63JATQbNqjs/pSXs1RcPuKi7NRmNhGyELKuz71bPu1kQ9fLap/2oLbOPMDjfsvRwRol+tYql9mt77W1VimiUKAvSg2P+69uLjIZ973WOEf5YTzy3p1fS9uIc712W6VTmzB5PhiTpAGn8rg8ZEpevs+9q7l5uD8vtT1BdQSbKFReYpFz2eobGJGSbm5xua9flDL2hjZRA3gv614nzNrzYVWZM0eKHDcKtxzBQf0Lg7g9ghrYccf6diE8xE9DFBTpkaruEI+l/ea1CtSFGsUitGa/kq7ATFmdBQsEgr5GbZ+m3MSPDiSmMKJc9KnobudF+ZKamVgDfuM76Uv+eAaOcIEPROuYtNDahDqIIAxp85kdukcLuoOELN1xErSo4++wQEtKktPoC2DEHzsF9mgzEduZbMSXA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 03:17:53PM -0500, Josef Bacik wrote:
> The mark_victim tracepoint has the raw value of a kuid_t, which only
> happens to be the uid in the initial user namespace.
> 
> Use from_kuid() instead, like the rest of the file.  No functional change.
> 
> Signed-off-by: Josef Bacik <josef@bacik.io>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

