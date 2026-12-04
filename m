Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC857606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 23:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hQbLvvZ7
Received: by kanga.kvack.org (Postfix)
	id B1EBD6B00EF; Fri,  4 Dec 2026 18:35:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ACFAB6B05B1; Fri,  4 Dec 2026 18:35:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0CA76B05B2; Fri,  4 Dec 2026 18:35:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 816D66B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:35:43 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id ED61E1C3F92
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:35:42 +0000 (UTC)
X-FDA: 85507910124.08.21C00F0
Received: from mta0.migadu.com (out-87.mta0.migadu.com [91.218.175.87])
	by imf01.hostedemail.com (Postfix) with ESMTP id E78E940008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:35:40 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hQbLvvZ7;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.87 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796427341;
	b=hY4lBlTf7aA42ZVBQFzMIk+RzTAN/2frQ89UkZB4uZDjMoTlSrZjieXif7jokicJ92ulky
	rC/ubnizZklswfjWIcQZfpFuNnNwmuap0Xe3RWuneli4Rb0tF/l9iOYLEH1kDY3WyN0/gz
	JJaxFv1GaKT33WEHjM8UKgMBmsXjbjY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796427341;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2eWpjHR5G0wQzIeIdWm/wrbQ8A1qiuljTfroyDaZ9V4=;
	b=gsnxZ/iBgHVeZqOYD9Lse005VcwYWE1qk9iScsNJTs13iYJgo71WAZKPg0x08pNtF8iX2x
	Jal3AjVzz9Ckx0xzVmO+1ZLgnDoNe0rWeTqnOA1yOyndVf5SUVeycCRw2SSWRrAoqx5nJv
	y9A0iajwAmlN7hXGocdUo8vPoxbe1Xo=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hQbLvvZ7;
	spf=pass (imf01.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.87 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=T+o2WGXZZzFJAEF8wJbsvfYY09DNP4VfQSpi+hbpW/I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796427339; v=1; x=1797032139;
 b=hQbLvvZ7u6EDSY97nFA6aOEaNLPGmjbpgaUsOd8AYHAXzBlmehS6TieqjcY6AeKIONf+X1JN
 0vMOUxNE+Hsk844rxCzmHd8igAqELcrMyvmaU1nHwtsPf/EP50s/e0E85AHJHhAGFskAnZ8FbT3
 ik0B3jcO4wt/Ql0WvuJn3n2Q=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 891515435daf85b9;
	Fri, 04 Dec 2026 23:35:39 +0000
X-Mizu-Trace-ID: 891515435daf85b9
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 15:35:33 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Espen Tveit <espen.tveit@outlook.com>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T.J. Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, "cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, 
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Message-ID: <axNOCs88_0jzptTL@linux.dev>
References: <AMBPR01MB119790E74A4DD3605C1479FD8E54A2@AMBPR01MB11979.eurprd01.prod.exchangelabs.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AMBPR01MB119790E74A4DD3605C1479FD8E54A2@AMBPR01MB11979.eurprd01.prod.exchangelabs.com>
X-Rspam-User:
X-Rspamd-Queue-Id: E78E940008
X-Rspamd-Server: rspam03
X-Stat-Signature: cg7nhqero1enkeexjoo5fru6qygdi8xb
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796427340-239156
X-HE-Meta: U2FsdGVkX19RdOya2aXgq4Zmigp7mF2C8v+uAOgEmlKlP0l5Kh8xVO7AxJSIcmHMHprxNdrIvXxBifztywsvl/LdtmYZnzksK5148O3wRH0gR7r6BzxxkyJwLXMfMxIVkxP71TbHw9FuhtsyzLxDIzDNN9N6iveiFmiJ+0xZDcRbUygt0dwWDiSKB9Nkql/CyZldGWmXet4pK62UOt8rKiVNk2Z3RkeNo6eljbqSemjoHtngEETjS9bHa3pvy1Z9I2HzRF8APBXXO976mBc4gQNRPEdefYbvNu8LvqAAXj8WTTv5sXayJ2Zqri29Ua2dfjL//2o1zMRckT+nW/yOJ28HeLDcaCWJMpi/yCyMlhOZXh7WMo0cwovFq7P3AjiFOgJNqUiZsizCjRT6g/j2lMYjEB3JqjMXVxEHLHIpdZI4je7OpzV+lui77YQwiiPidXpQLraFSvp/aHcQ9YIsyrA8V7O/nThzZSalEMkGrIGnRo0T75wcXLKbQFhZTXGeNDnEFmTyn4xgOoF9KhHjrXYY1dAvJqW5QXx34KWxTQ/DYpZazK3U6VtCrdfcHAcgTjo8RWkWvnT1G5OHqEuL0+qs4a9cNaOLpeE9CuFKSK+HspyFg5Uu589SGMcncM6cLTXzyuJ7HcYLNVrAhqQs2Oj/Ey0ZpBBqca8Dvp/2BZCCHIuWybcCUFljx89kX8cYWhdcF/KYdCbwrMTtbjTFntQdxlrbU+hZxITn8whVA/ytLUWB/8rSDHHUz9RItqPmu/mrYE/EJU+YOyru2tVSVjSNWbCTXLnIRoJvYdtxmLh5H+CgwMEe5GZpPGCwkz5jho6zPmhP7vosyVtsyvCFdeP19G2QtPAplxz0oTa4bLDr7wPIIgI82gLjEcsMpvzdOvZB413T66j6P6jB4tJ5ti2xn29O01H2FPrAsid/70PZ/dwl8jTewiLd/aU+k9aB/XD2jjYM+ePPYjKp/j2
 PSfl2RiF
 5LkgOy2g8dMPLpyY/wtNntpTouUptR8i3z9Z2D7c/0LHfpB12Q+SwynIuwvP6NE+6GfwKwvG1hqyhKkxStW9A8KB36Jo3kPLSX6NtlsVPwew4/j/tkvtaQcodnDvpQjkhkFv2JQdgjXszoubxCZ9h6EVSxQlp+zY/Z7651gMSJvl2Rb250+jCpyw+PrAkHkJBz5OomJnYM12BtQUBB8x4BCpSAC7xzssigG69ivvisQn8ypp5nmzblx+6SmM69/3LW3/oWoxboIsQnkRe5jq/nitAcFfTLbXYylALknjtHMo/0diqz4zgFFGEbtOHSBAf/H7zbTZ3ITqgPbgnSx5JgSlumsdNBJTcIyzxP0Kkc7Wb/YhNNUfCLoy38tEocCH8L3ed8F3Rh7ieeYOnAttO1dlD24grtdv0Stk5Jam1zQdZnZM7aiJDfPH0psDzh3f6i17O/ZY1VSkeg+VeQtn1nCrDxAzT+Ao/uFBNGAbWFX3BvOTFYE7/AvuE7/LHELAo4FtINAKd50dpeA3TDliKnN5ul58saKZSQuAN8QpfQdr1rHZU1yxXRFxBGrcvz0R0k0EKqFWkTA0nEYnAiehcHZa2CP4XzLbfPHad
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Espen,

On Fri, Dec 04, 2026 at 11:16:50PM +0000, Espen Tveit wrote:
> Hi Shakeel,
> 
> While experimenting with a TLA+ solver (warpspec) against patch 12, I
> found two races between pass 1 and pass 2. Details follow (LLM-drafted,
> cross-checked against the patch code):

Thanks for the report, I will take a look. Can you also run your TLA+ solver
against patch 11 ("cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze")?

