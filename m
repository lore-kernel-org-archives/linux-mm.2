Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9273B606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=es9LJoNh
Received: by kanga.kvack.org (Postfix)
	id 9EAB96B05B3; Tue,  8 Dec 2026 10:50:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99BED6B05B4; Tue,  8 Dec 2026 10:50:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B19E6B05B5; Tue,  8 Dec 2026 10:50:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E5886B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:50:03 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E8BDB140B7C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:50:02 +0000 (UTC)
X-FDA: 85521251844.05.7360782
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 3D73F4000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:50:01 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=es9LJoNh;
	spf=pass (imf12.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796745001;
	b=64rAnV/2Bus/MNUo3pNh3JCfSF8dxGtwtgW1F/BpIz+ArbjzueBQo1l0P6GfZXdmaSboD7
	s/qciN3ObsQTTjtHzilogqXeWx1luj7CNIJq2cnr/rWKGjTUYmYTSbDIlN+8RUtMW05n5T
	/ts+Ydu66iGNDqoV/qqVe8dQsNRngnw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796745001;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8E2/4HztQdtISEv5iP1zb+Y8AhsIS+HjZz2WTAIG3CU=;
	b=1b3WPd3PKRrp29YThl9AikpRx+09RE1I2jof9gG/FoM7zZ5OAvskNEpT3jCnLB8wCaYsIC
	6JNFDgV/53NyyZaPGphCGatZH9+w8O8uo/ODm3cAKQz4WAVDVqeWvijiZZgFmsGEWnFfOa
	VFWUn6GNxm3Pzh+Vn4vopVN5p0nsso8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=es9LJoNh;
	spf=pass (imf12.hostedemail.com: domain of tj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2EBFA43935;
	Tue,  8 Dec 2026 15:50:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E14C61F00936;
	Tue,  8 Dec 2026 15:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745000;
	bh=8E2/4HztQdtISEv5iP1zb+Y8AhsIS+HjZz2WTAIG3CU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=es9LJoNhtwtUP7vBpqslzLt0NYHc5ulY8dE3Y13r+CrKLckHap+GavhnBTG1PdbeN
	 kyLatZbGTSR8tMv7uXC9P3515HJia+d9UYLaLF0+Mt4IofhGpPa1Jgu279SoHuWsVq
	 RjZn8YKlxFtfa12F5dE7+3anO0JoVSDrHc4fChdm2T9Sqb3U5Zh5DeRdQIGw1O3t/9
	 TNxQ2cyS7qRLRXH5HA8MMIBt6dLCKcKp5rRXvvqugicm4W5s1uV9ZjNYWvdYFWcxhp
	 CjeK8rnD02X+BQ6D0YDw3qu41VdsrYM1nCyvYd9Bhj4BI8uuUvV02I4mZqdCbogqIX
	 z2CaRzvXETocA==
Date: Tue, 08 Dec 2026 05:49:59 -1000
Message-ID: <5ce23cdb007c0c5d29bc26ab04a1f624@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v3 03/12] cgroup: refuse cgroup.kill below a threaded cgroup
In-Reply-To: <20261204184041.1489976-4-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev> <20261204184041.1489976-4-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3D73F4000E
X-Stat-Signature: ratrg5natb8b9ie9k1x3753qzx6jzcun
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796745001-590865
X-HE-Meta: U2FsdGVkX19EcrKBSGeph8lPJCIyHFxZPUnGDbLQpC9P8O4zZ1nKPO0IEY319d7b2bDI+og5LEPlBBEONgmQ2e/qwbTuOM6z1tZE4rCwx9vtnpoeuHTgIaJcMp3W3zZ5qTZjIPptlJoT6VEjS8aLcYAH9dc2CquVHX49vr4Aiq7ocoIOYpieC3YRHflmmoWuKBaAijEOALvFi709oVvEoQFtJ4UptNvtMWM7kNIqgujuIBLehAJLaaYISZogwwcU4B/RCtm6Pf1GyhW+iPpEjunYtbhrJHgJTIiy4w64k1F/KWtOYGh1MQLqXzVUqixEgvczBw6nt07pGnHcWyFQtiXBNnWQG/EPU6fHa12ilLSijgW0BsOIKS7D/QtgmOt0OmEccLOXBnukqzfhvLr0AtlJoVzksdY4vij49su6WePg5yHUCYabYWRkQ1vSw+7xPZKHxRp4RK8hS82qNXOP+OP5pvcmNzaGRL0PEG3kep2B1NVaTg8hzVRdFGprP+KkrHqZmYj4VJogqP1l8PICH/zXVR8EKxpQXdXKaNrZyIUK1zWsxUW1xqE4WH7uywZFUn38718L9W3fI1obm/EGW+gzZcbnRqiTYXKnUb1v8wjWiIZ8Io3mGj0oQ+v3Lq1g3rpZOMkPRAB5ChaDrynwJtFmlXeWKELfn4gvx3+eXWmVqajsXDOmrTiTcYqiCVOXFIunFKJ9iZdk6wi15hyEoHLLew+zRw8m7OOj5uRJZl3//wFy5zkpDLNOCpOC6F9r0eQWePSAvYnhx4ZgrOGozPhpoQuy/68yTzW0j04TYn5ETFtMtkIOlt3u92AQ9j+2wVuFTBTCTntG5NF7CjDQqqjZzb1Eyav4WSyKXj+gh4Myapi+miR5ChB2rENdcn35xXUCHPc4+AJVteSsrJx6ppPXKZhsvQpH/+XHSQMTl2Paq8DxGmV8Rfhy14SbmKEeX3uCVdh4slt4gPVd99i
 IjVV7ad6
 wH4WzNHtG1z4w2FLpQTLoVUeu+63l2VFPFhVy/F8o3JTs9w31/yUU/Y/mXMkLPZBnUN5PLkoEqfJme/ji5e4Glz2iUi/rRov8VA+SDRyPumN9zJ8QsABTa8BqRUnLI+t0qywacAb/PR9G1uJgQ1nE4homXsN8GXQTFWcW/qP1YokWp8te1CcPjLIHw0spP87i3ysynCeJ1o7U523HgsAfIsXhekzBcq3r8prS3hIPpw3LcCkavEBz7hQTFMCnpf39WOsECSdUgNZ+FDHREpHaAPg/ax+PUnNS2M4mBuaYjbSV2Jsw2OnJYqBEMQuHh+1rBUqFHYSxbz8otfo5KMydaTFnoy+ydmVscIpAYyzXFs/r1rZErLzMy/9vq9mbX68wrpBLSmgPOfOGvTAo8jSeODZriJfp08E0SJyvExDDQtDoo6oWnlm4jWgH03HtDhkPMdOIlGQ9Im2YJjV8WpAElPynFpLVNbuNQaR+q1WaFG3he4w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Fri, Dec 04, 2026 at 10:40:32AM -0800, Shakeel Butt wrote:
...
> -	if (cgroup_is_threaded(cgrp))
> +	if (cgroup_in_threaded_subtree(cgrp))
>  		ret = -EOPNOTSUPP;

Can this test !cgroup_is_valid_domain(cgrp) instead of adding a new
helper? Then cgroup.kill works only where cgroup.type reads "domain" or
"domain threaded".

Thanks.

--
tejun

