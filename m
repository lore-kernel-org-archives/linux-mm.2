Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C3AB606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 00:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ImZWi+tW
Received: by kanga.kvack.org (Postfix)
	id 25B5C6B00EF; Wed,  2 Dec 2026 19:00:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 20C576B05B1; Wed,  2 Dec 2026 19:00:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 122666B05B2; Wed,  2 Dec 2026 19:00:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E74676B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:00:48 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6484AA0564
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:00:48 +0000 (UTC)
X-FDA: 85500715776.03.BB2BA79
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 8C6AF4001D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:00:46 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=ImZWi+tW;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796256046;
	b=Va5eLiK3YJg/QDMGkE79hpxH+WlCCJXbutDN/13iZkiPO+StYVrRODajtB2moEAzXC8yxl
	M2PODbzDMGn/n0YfIIXVoY5z9ZZ/4s1VwE5Xz1wHmPaDC3YDRTScD6CEDvT93xj8BHmFJw
	1haaEhspQ5pWE4m0E0qtLPrrk7Wda48=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796256046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6dGO1auA+xAgh9/oNRrzIqTmhm5nMhIjzZ2Kobk59qQ=;
	b=nMwLLKvFZOYJR471SyqPCuXcnjBwqbu3nXwxDLGVfcU04akg5R2RtzGAskBMpUvSEsgjN/
	5cslWFMfkuSUmDrrDzMyGFHZwlW2wuP4oIAsG4GU5ReEW0vOFm9YjTxPG5tOgrToLfp7m0
	Abj53g2MoBFtzt8BlG8b4WqFeU/YiH4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=ImZWi+tW;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 926D460CF1;
	Thu,  3 Dec 2026 00:00:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9EC81F000C1;
	Thu,  3 Dec 2026 00:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796256045;
	bh=6dGO1auA+xAgh9/oNRrzIqTmhm5nMhIjzZ2Kobk59qQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ImZWi+tWZOra0Tn/ZQbSQ0NJXjFm5oqeQU0XNiwBExcXhi7l7Ix2h/HCNk9zuTiiL
	 3xl8Cl4pe+1Y9H4Osj5FwCBXMfXPKDCRDia6GLfMoOZD7bgH+xDOR+n4eC5E7gYC2A
	 34DoDRE16zg9k+o5l6v7Ui+tVKebf7JVGGv8uVDg=
Date: Wed, 2 Dec 2026 16:00:44 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Barry Song <baohua@kernel.org>
Cc: Chuanhua Han <hanchuanhua802@gmail.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, Axel Rasmussen
 <axelrasmussen@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org, Michal Hocko
 <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt
 <shakeel.butt@linux.dev>, Wei Xu <weixugc@google.com>, Yuanchu Xie
 <yuanchu@google.com>, Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: Re: [PATCH] mm/mglru: remove the unused scan_control argument of
 isolate_folio()
Message-Id: <20261202160044.24edcb343f3e84981edaec7a@linux-foundation.org>
In-Reply-To: <CAGsJ_4yXHYijD04b59V-HBMbCbGy+rAXP6sLsnmZfYv6i2mJ5Q@mail.gmail.com>
References: <20261202135055.5703-1-hanchuanhua@xiaomi.com>
	<CAGsJ_4yXHYijD04b59V-HBMbCbGy+rAXP6sLsnmZfYv6i2mJ5Q@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: i8ff7hjycy5e9kxermu93ubnndcy7jpx
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8C6AF4001D
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796256046-490400
X-HE-Meta: U2FsdGVkX1+aeFwb2bj/lzUKzjnNlQB5Wnk9C1840XcqIa3jhkm1AOt1KEM0FK+n5YlIgRH6/AuBXD8zGKjBhzBQJFO6Bf04OXIxtZUF34RS3bhQk2Qg9hUeRUnQyO6SBXQrrm8TJ2rNSycV3rLbRfctokM6BtbOyOR+nSspkP1Anx6A19nsnr9S0e9RA5aSgJkt6rIqa9Y8YqRwjJMJTZf57b0KtL++4ZZHb0nVaEaEqXe8iGrZbGeVbbFAcDjbu1A8KPbOr5IFgH+QvGvA4kE5uVwGC8o9RrTtDwctlCkZgb96AiOVsTtKs3n2Q+0lPxGpDGjYHVmsfwLk3HZTnoFRXDmn00+IyWm0SUEaVZLfmh6j7myTP7iRPXgFRSyg4683nXcDCO01CFI/L3E+XQ5PKr6R5ldg4/5w5KHuroDhAKdYuFyCQ3BqVx0rJMXx0fF318aO2fU0eW6P36ZzBbs67Xg73kcMX/5uAntIGz5cc7+ZiXMKC4R/k03zielTC7Vsu8AwgQ46UVYpD4/EuHGXe4PMD+SHbV2RpFZiEU+XmK/C6Y681goonXPm6mXESu/8wj+bVmOxKkd6fLbap1FcfWldneH83KpaHvTu44h4gq3mURhIKht5MV2TdaN0YXv6cfF00wT42Ni/R5rR+j06K4VbQgco9fzkKRpprXu2NE2a1zGVWSHuL/mnS5OW9awsyiAve+vqyd4pAu2siTBPWcoBUkelUFQTwc8uZ/fVAiklermHDMhD6X+mP9UXK3KozCOYYizfhHyU/07UZZdwByeX0s2dzw4vajJhgFcap5XD9FPDJbVuPsmQlcM3f7yYkNWknG9qx+aW+QM5dF06zS5FPoSMV6z2recdOGIr8c0v5pEzR0UTyqda4sk/v40+GwaLEosRCdZTH1w2+qx7cKnl/9HaUA2cJP4YQjX3wgcaGeJwXd2/HwzBIeboyMINwNdXHKRvOVMa7mS
 0q9SES9I
 viU1UHQUqz+LSfweiscCIBk58zok3IULkjCp9f9zsXD+QI+kMQTjKJMqZHQV64UJGwD2LYfOtsM+QEl+qbC3AMAAwZE7pcNk9PZo2SUJlypqAH9/6H6kJnAmcJSZA27YXT7xCrMZCwcY0PMyz+z6CyTxqlGCcVaL3pY+/DfRdn/jErimun2rfv+6dITZOu3D1YH5WdyqB8/ilpwME/hb55lAaO1AP4C564r1mC8bnk6c0518qdl2EzNltIRsL8JhPuricr7PZ37D4vYWnox2NX8QeNCLg7Al3cIPGtfd1ohFBL6ijANuLeoMZ2Mj7idqWbAzfHmV4oVuqc/3Ol/nbyZOlnP3LhEapwPn11ixwiI6CrQAl9/mDPdCzbQ2VRDZwM7g+HTn8kf2X2mSXv7eJ+F3n03pOz83GlhGG9+6VaGfJrdGdMoWhXkVOjEZzRhQPWg2UAPlbycF7CrlIEV6cQTXsmE5e1S1uV63YKhLy8WMLDfGr7ARtNd9RBp6orUhnrXnTFQQN3dncOpkNLPbs+KdkMzYTtVHq6MLhsCEKqbmpRg4Vw9JbSmqKbU2XA6XK5XKm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 05:15:03 +0800 Barry Song <baohua@kernel.org> wrote:

> On Wed, Dec 2, 2026 at 9:51 PM Chuanhua Han <hanchuanhua802@gmail.com> wrote:
> >
> > Since commit acd22fbb9f47 ("mm/mglru: remove redundant swap constrained
> > check upon isolation") removed the sc->gfp_mask check, isolate_folio()
> > no longer uses its scan_control argument. Remove it.
> >
> > No functional change.
> >
> > Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> > ---
> 
> The patch looks correct, but your From address doesn't match your
> Signed-off-by. Please send a v2 to fix this.

Yes please.

I often just fix these things up because they're obvious, but
git-log|grep "Chuanhua Han" is not obvious!

> Feel free to add the following tag in v2:
> 
> Reviewed-by: Barry Song <baohua@kernel.org>

Cool.  I queued this for testing and added a note that the email
addresses need work.


