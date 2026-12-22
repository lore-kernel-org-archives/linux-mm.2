Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0F83606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 10:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b54ZfdWH
Received: by kanga.kvack.org (Postfix)
	id 99BFE6B05B0; Tue, 22 Dec 2026 05:13:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 924AE6B05B1; Tue, 22 Dec 2026 05:13:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 818E96B05B2; Tue, 22 Dec 2026 05:13:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 995076B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:13:56 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B1FB1817BC
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:13:53 +0000 (UTC)
X-FDA: 85571207946.10.FDB67A9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id E79E0C000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:13:51 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=b54ZfdWH;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org;
	spf=pass (imf28.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797934432;
	b=eDLmxWC23AJBD6kUbemTQNOH/Jw3J9zDZhBrCpWHARgLdTOByG5N31N8U0zTi3EZmMYwXD
	kKar4ZqJT6CnsBfWPpn5e9+rQxqlYSNrgutiXkd+vCCPELvmKWHiP+R9bQ9qYwTmK1TaEG
	ieTI+MF1M8x7gZIZcTBybia+Mlpotjk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797934432;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YkO7IV5BAnlIKvT+2EX3lsqKIQ7n2Bo9m3mCXm5YT+g=;
	b=o2kaoqA/kEXaebVj5z93zKgENd7EomwuZOd4SxmSDgZYxU5fUZ+ozzxe3iSs+Ld0Fo/mD0
	I7k0rldFjuBpZDPOAs4FYXSOSUQUeopChsAABe48fWCRtNofF6A3Wp5hz8ZgdruSyyYjMm
	nfir/rUsAuMowqFGptIXxXH5yagnRSk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=b54ZfdWH;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org;
	spf=pass (imf28.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C230E439E5;
	Tue, 22 Dec 2026 10:13:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE891F000D9;
	Tue, 22 Dec 2026 10:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797934430;
	bh=YkO7IV5BAnlIKvT+2EX3lsqKIQ7n2Bo9m3mCXm5YT+g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b54ZfdWHcOzum6IH9Pef2QnH5vxl46nSdWAbjmBAhBaFWslA/1USlbVRePq66jq69
	 gAJj7vCEVR8jL/QeOkXve7vE+TG3acJqotrem9NYUHJNTKBwFueo3sTWaUV/Dsa29g
	 D/41Q7SptkGJCQ4ZuuQOQy9aTxp09/bqre7JdLM8=
Date: Tue, 22 Dec 2026 11:14:26 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Kalesh Singh <kaleshsingh@google.com>
Cc: stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>, Sasha Levin <sashal@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	android-mm@google.com, android-kernel-team@google.com,
	Willy Huang <willyhuang@google.com>,
	Martin Liu <liumartin@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>,
	Quentin Perret <qperret@google.com>,
	Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale
 free pointer
Message-ID: <2026122213-energy-unlovable-adf6@gregkh>
References: <20261222083919.1847464-1-kaleshsingh@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222083919.1847464-1-kaleshsingh@google.com>
X-Stat-Signature: cryanf7on4h9pcm518ihw8e6pwxnij94
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E79E0C000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797934431-245611
X-HE-Meta: U2FsdGVkX18KmrGmkkX4ELgn3PwlyGsvaQYrL6eleIBHR3a+0Af5+h1tdAtD99TgezVh/kmzOrcz0lrWN5HMRBFM1kxDXCdYfhWFMYIOwd4D9JLtSboJT4OBRfwMLC+N8wVI9Fw36556pTgHTGjYlUoeif6+PJW8hiQGV6tsoRq5CB7zfub+EUneIq2orMfWdIcYj/DmOXprXfi4XH7CS0YM7O7DBNH5RgFbhd63deWBaL5PrKvZP21OO4jmPReen7GTE+gfVc18cdGAzUpihndsr9QwiMxEpJ0xUB8OpyeZRJ58dtBilA/jbrWsjoH5EmOb3xPaYdbQh8CR7/FgfR3m46XSR4b4ZRcL/SialThhCRzObJMHsk120Ntq7z+QQYuEeIkkGwP0BJso6gHxxDo3PdOkSz2DXZ3wc2w0N4v9QV+AsTp0W7oe+KG7UTbDfC8TGHWvfoCPWi0//GU3EyjWpoBo6xnnzHsAAPm7ZQD8wMFaHYuXv0g6gg+xFm/15j7wWbPjYsIxlpq80zydC0FJI0X5sCg22seI/L9gQbeGygxom6dYsmNlmX1IVOOW9yPJmiOTspd3OJ3NHqmuKC2LTknN+IaGyEtEhx13HZkNPWfcqYMj5AUMzwDmjaFSNJk8L/IawPwjqPO+7HPApmzZWCtM5g2z+4eEE9cu77hFjn7W8yfCznYP2/TnMyVd5wBQkP48jrxRZomdcjGg1EYqamwcyLvB53ZUH7BSyjkcFQGTgf7oyZ1uRjVuT5d66PRJjZ0d7o4HB8DSYEun7WLKlQCdu3RY3fA5mU7jKZ555shcqotASnF9kqGvUO5s/Qpr+2YQf9zVo9aGrpENSXFSSqs/1f6cPgPmVze961UFXK55e7pVTrxghIt933yjlvlAo3ZHzNhw6Rz/hJmwIt1m6I6bwYcIBHHI79rhoBlIC6qJvUVI0YjbWEp8LlgLRJYQAqK06/3WQJqEbJP
 sVvF/NKY
 +H+jOPJbH/SDxVqJXz5mRKV5TPiaOPbFhRETjh8h1g3YpjfONftO8jkg4rxx4GAQumIJmDKixM7bd8KaDjXF7JDCmUNf4z6a4zxGIkI61VsKKfpS8Nd79177nj8vRw3OFnXZQmHg7THFMLwLS5AYtHxgPoFTXY/ZNAcL8J/e9901m3ZA9qoCZI+Dhv+hKWHAU8PhdNDmBrpStetcimyBvjGG2l+63zobQ2ypzs/rjdij806K0IKIqYt0A4pUkihUhRne0vfQI2JkJALYNy72qDK20O2larg/MaFWVxQtcKiGPdhB2owexcsjuPtxMkJVqQM/QrLu2EMg8SRoTYG16LeH1S16p2tgJZ2YqjKmFNggxiiKWmWehpWLTYMguGIrBkx25jdgd0AU3io3Z+NCz2N/cDlt2FCf3RBsbBpDtJnntSwrbrm4rxfstJYTHHraF6o4AID8EuhIzeKeXI5tuL7BhrJcCDnrjqFD3WJ0Cw7qvQuJB8isLZvyk6imO2wJmhVzBsZAlQsfKSi5cOro8R+pzmz8lTvzRS5fTC7whoICbrCOnAkLthpnMWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:39:19AM +0000, Kalesh Singh wrote:
> [ Stable-only: commit 17c38c88294d ("slab: remove cpu (partial) slabs
>   usage from allocation paths") removed this code in v7.0 and cannot be
>   backported on its own. ]

Why can't the whole series be backported?  Why this one-off?  It will
cause problems in the future for other fixes and backports as well, so
we almost never want to do this.

And if you do want to do this, we need buy-in and review from the mm
maintainers that this is ok.  Please get that.

thanks,

greg k-h

