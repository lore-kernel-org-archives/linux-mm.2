Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B7BE606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 10:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=nXOZ7l+Q
Received: by kanga.kvack.org (Postfix)
	id 15A5F6B05B6; Sat, 12 Dec 2026 05:53:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10D2E6B05B7; Sat, 12 Dec 2026 05:53:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0211E6B05B8; Sat, 12 Dec 2026 05:53:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8E65E6B05B6
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 05:53:15 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 91C861607CB
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:53:13 +0000 (UTC)
X-FDA: 85535019066.02.4F31560
Received: from out-93wp-a21.jellyfish.systems (out-93wp-a21.jellyfish.systems [104.207.68.21])
	by imf14.hostedemail.com (Postfix) with ESMTP id C957B100010
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:53:11 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=nXOZ7l+Q;
	spf=pass (imf14.hostedemail.com: domain of hi@tychen.cc designates 104.207.68.21 as permitted sender) smtp.mailfrom=hi@tychen.cc;
	dmarc=pass (policy=none) header.from=tychen.cc
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797072792;
	b=ZMmAo9qgWlviHa3ek+tqHz/SWVKmO/0fJa0iQzIDDsHT3YLK8YwHX3sYXCQ73u+O7usXZU
	Lz35yeKg+ErSV5TPb3H7KopWVUXAWxlJzh1I32NgxovGNRESno7tkqA4GVDDw1IuvhM2jl
	1bHhU1adRB7nTbwpMukdSfS369gNq6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797072792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=V2ctxBAxGu5wS6vLn7QpG3ORLh97W96Aeo448uPT924=;
	b=OJty8hTcvwYzutB583CIi/nhO2FNbe8541ZGpnsmyT/TKExOVPh8ciW2Si/YiowVX0Kg2H
	BfoWHtCoBoJHwTwpA3n1V37Z7brA/PxGQyE/4uZQfhcuYdukpLU2GV33WVMERMBRvJ5N8r
	puukDBQ2mLeSRzeFiv1FTusKdCwSHPQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=nXOZ7l+Q;
	spf=pass (imf14.hostedemail.com: domain of hi@tychen.cc designates 104.207.68.21 as permitted sender) smtp.mailfrom=hi@tychen.cc;
	dmarc=pass (policy=none) header.from=tychen.cc
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmjvk0mPjz8sWQ;
	Sat, 12 Dec 2026 10:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797072772;
	bh=V2ctxBAxGu5wS6vLn7QpG3ORLh97W96Aeo448uPT924=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=nXOZ7l+Qgheo5DQQT2zMZmJtXHsB5oXTFkSh1c3njSIGIXxeSIpyxkkriCLMRE3oX
	 vPDhmSqKEhBx+0/ixn4jdRlGIgQmTTX9JqMI7w8SoK00AHdWHIKvzR+PazxiotpLld
	 130A/iJR88V4caUStxDHzPC88WAdXwfAX7510FNZ8cgjX6Fx9jndjlUa9wZb2FtIwB
	 zZ6O45s1pPFQubnkAJEHMBs6VzjV+Lulm+mKOlK3BwR2Lj3QReWTo8bRVuO8f/wXLp
	 3NelWP7YKjTomXxCsH3BPSvD+Gj27PfJ2bFyv8r/PQFPrkxTf1orUJXFgoE00HGH2r
	 OmC1MOuCGltLg==
From: Tianyi Chen <hi@tychen.cc>
To: Tal Zussman <tz2294@columbia.edu>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
    Andrew Morton <akpm@linux-foundation.org>, Jens Axboe <axboe@kernel.dk>,
    linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] mm/filemap: only drop dropbehind folios on uncached reads
In-Reply-To: <20261120-filemap-dropbehind-read-v1-1-a373ac3fd993@columbia.edu>
References: <20261120-filemap-dropbehind-read-v1-1-a373ac3fd993@columbia.edu>
Date: Sat, 12 Dec 2026 19:52:47 +0900
Message-ID: <179707276744.690681.11401831144770021602@tychen.cc>
X-Envelope-From: hi@tychen.cc
X-Rspam-User:
X-Rspamd-Queue-Id: C957B100010
X-Rspamd-Server: rspam03
X-Stat-Signature: u68zn49w3ypx4t6q9i19ijzb7gbg9qjx
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797072791-23784
X-HE-Meta: U2FsdGVkX1+fHCtKhVplCWaXMmoTTstOmimhGHINiWK2ZvD+MwGg9HxqM3nO4jTvik5TRkRTdmEWXDDRgaeM2Tf2YoUOJ/m+PtqwZA5Unm65jXboqqG9FXGBFj9baIMqqmfCuakJB/e7CMo23n7eKjVza9zVKbGd//aVY/CHafNGFf8LxWf7aWGl/LtMjGvbe19VXwhi6uUoi41pv0yk0CjL/AClCNchjOZeB4vDGMM2fRcA3GZo7lZ/450qdFkEg4CIJLUlKwI3aUpePCH0tUDVV5B25RdljkaoGBgsY7TmbiDceFbNHo0H6MBlcfI7F3O78ETZWI495Rbo0i+FEr/XHlAcnhi1Ufhx1QneZos+YAoJThHyFu199MorYhJgsInnn/Fd24HPkrZMThMpQDs492Bcp4BzT1WQDU5t81b/VsN0nIsmmE3ZgjOy1k/yXl4NZz6/fdU4S3mQXao4Y551mtLnKwcqIKGHAMENReiov/dDdNk5tZ3468IaXdQRKZ7O9yO6uTR+ZRpzaEB9WkJbSInWFylBeXoaJumwMQGIedKJNKPY4xUymJMcv1i1beftekfNDtR7uAv1mAtpJW655GPzC/VG2XBqNUKng6ESSFGvLFCPIQ/DP6Rv+avRci+TUbyvnPAH4FS1oMLPlnUc45XMSSSv+AJp1PrQ/F1PVw9V7MPVYxYJQDzxK4wbn+3AuQGhZxddqOMR4LWD41XYDrJueDFo1pihVmq8APBhnTXOUjOB+hv1KDFcCvDGbMui0pTKqc/rZNmIScNT1G81NjUKVdFGu8S3Gn0Z+MTpSf3c7hqGXP74CoRUiw3dhSGpUBzBXIkyUUNfF1G31rW4hkjm9AgbOtey2EcZEQgKDIGIZQ1a0vociK/BzyMPT+Yph3fJRHmOQYq2ZzPOck4jyFFzOCke6sViO67WshSHQBO3ijmz8KolFLTGIE5zSfcf9VYMMEONhwWGixO
 rTC6MYDn
 D+pomoaQc+u+/12Svq6hXp4MfrSo0+aAIZcuc7/6Et2/7PNXbelBIyIM+XnySR0w2uBpv6ZYvRI/xXjkp8XJlwKrTns+D0r306D0xWDSQTXqStCpfuXD1it5Yppi4sv7wpxH/RrZEkEm4PPlrFSbO0iE6buHA0/nXnM5d9qvAyJbkiQ997+ehY4smQynJbZt3TzWIPPmqSgqy3g6iwJ+mRqLj/AdCFat0WIXkc/E9FMRGaybAf6HaxE8Qs2axta+NUCRjHcCb6kAa+PJuCOVL07NbSLd5PLMIZhIK/bSwF4tCXwrLQWAMYDsxJlZKSeCepdvqfUHJGRdQQXRgAqCidClflRv475i+gmxhxgYBERXfMU/obAqZtEJOwB8/PSv8TMgVrJcgLrh+nOCTymgW/qZFAHGUNXrgSn/XBreJG1SsxNRJh6m6dZXa3XU2/XeOfC8ByzWgPqcX2CVXz2xhNikaX+B1rfyrsQB016SHeUduAzSCkK2vFLbcD4vKhMGds0G80Y3dS0jFgoQpBr8ksWjOxww2Cq7Gq79VL+x8drth83BbQ3t6ziHh6nlwBruq3yj1vjuIYbAKfxHztVhg1MTEG6dCaurmbk+RCDTE81FeY/s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Tal,

I reran my reproducer on v7.4-rc6 with ext4. A plain pread() of
the first page prefetched past the 64 KiB RWF_DONTCACHE read
evicted it in all five runs without the patch and kept it cached
in all five with the patch.

With RWF_DONTCACHE on the second read too, the page was still
dropped on both kernels. I didn't test concurrent writes or writeback.

Tested-by: Tianyi Chen <hi@tychen.cc>

Thanks,
Tianyi

