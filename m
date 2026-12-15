Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A158606A327
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:08:13 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 7C72D6B05B1; Tue, 15 Dec 2026 03:08:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 778A16B05B3; Tue, 15 Dec 2026 03:08:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68DF76B05B4; Tue, 15 Dec 2026 03:08:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 492336B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:08:12 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D01151C336B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:08:11 +0000 (UTC)
X-FDA: 85545489582.20.D87CB44
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0345D40009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:08:09 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf27.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797322090;
	b=O1TEa8FxkHuVEz2KsW3qwJBViNNmZure45SQFovwi5ncX2F3psCLWQL2PKW2oPfvN7sZMn
	3m4LHruV+YJ97DLjVlrSkvtRWGktv4qUvHm+YrAuy9ykVeoRlN3a5AK4BEMz0vWfgN0DUo
	VNNH7TfSamrbfeTgTwUCCHjT2fn1zvw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797322090;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A8TjgXrsh3BNcgnLTo7fAW3DtFxdr9wF7umyStwZEQw=;
	b=pCXKCqIJi8lirSNkPsbXfmM4bWBtox4LvlVUu7Iaub1A90j7Z/IDjUJ/fNXLEEV4tncnlV
	vuy2J+k8Gq/7Y/PwsAWR7RKnG+PzqiBjU4tSRsoEUHS5bOtbKrTToiDT1FbBdO7jJiMdOw
	QiPgEtYzltbePGTmwBefwZvULrrbCh8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf27.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 2BE3368D13; Tue, 15 Dec 2026 09:08:04 +0100 (CET)
Date: Tue, 15 Dec 2026 09:08:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 0/6] fs: free up FMODE_* bits
Message-ID: <20261215080803.GA27604@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jrg1emif1ma7yi95p7raczbxcnotbsdm
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 0345D40009
X-HE-Tag: 1797322089-65043
X-HE-Meta: U2FsdGVkX1+ZP27MSxOnHcJNPGJCwipSLxjfRtcxY5S5+foNpLMKVznpBoKGX2tfUNbRWnyUZN79R+FLDcCPxu2/8wPyx6dh4jF2a+p1fmyGCdOH8klx5VoQnQasphV7QIKwe1Nq97Kr0s/OPrACYdfoY00J5CNyblycXlLET0osWw46fjOTXQWz0bCsQKMqdtepHXeJg5ds/VwPN4ZRNUQkYtUo2DLLUtwoDO7SANi88bLeILtIBwO1Cbrtw6iP4cLnlx0ULqNTNmlEhatD4DqhiDVtRHi/L5nV9ESlgsK9lp0HWuv74usdSaVxCZzWrNvFttFrd3B2DbCtyhLBzawmfH8NV6R11imGaOVfsaRyAfNS/D5SJr9qEb39rTwZV/X1lmOaQcF++wDgZpurJCNT1BzbzA+6m/JLrtYUVUEuTFmqIt74OcPyZX/RwrK4rh3pF6X24iqyuCYw3CJaiXXVzIed5j6S7ONzWaZWQnMlhip3kZi6uyYJ6o+BircmSqxhJ89EXsF3IbXx+IHdaE3G84vCtRAhyyfYpPSW0djKZH/+3YiXvL5pC4ND8fTaZS6mmjqVCm8PY9SyZ/PVZEmHm+re9ASwOb8cBXZc5SN8M3zg+cTcLac7uIzD6LIwJJQoSnTaaWI/hsNl2Txr+vEEYQDw4aw56qz2eETGQ7qc0LtzPKf+N2c2nuMXNt3/Q8KFb64Do6sjrwqJtvV6U9C+xnkT1GC6QC9v92d8yXxPCBjpFPIbIwy+LVzJjgBS5kUcS+U2GKp0aPSrI3ITj5ywPPfBf7GQ1qSUT/NKwH+cTOxFBLeFTDFomRZgRNvVJFn9Nc9EoHRUakLshtJUhZbKobpwAofCWFAsvlkWMp73CpaOdgLqpyTs7A1+XpNN8j642FjYSkfYLfb7pNJUpyJVIOH3I09NScD6sco5B6VEMm7h25AyrPCKD+o1lHdEcoOdOG9uYF1usM4656I
 ilQjBhH3
 9YGF6KCb6uxgYgUrTYnNl+pcdbQi6UpY8OCu4inXD/Ji/HVZbOJYn0XxOj9CEJizAjD4WLd8KooREKcl5//k3S011T8qaT9WxIO7787w0X0ZUNrXwfNqhK2HKPh/pfdOBb3P74zjoeH6TTaOKKkjgPbW67Hs/MCHaC1SmTnFwVETaLsg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Theres some other relatively low hanging fruit.

 - FMODE_LSEEK should be able to go away now that the no_llssek
   madness is gone
 - FMODE_32BITHASH / FMODE_64BITHASH are a weird side-band to
   pretend nfsd is a compat process for ext4 and now the nfs
   client.  If nfs is switched to only look at them in readdir
   and store the plain offset in seek only like ext4 it could
   simply be passed in the readdir context.  If not we could
   either shoehorn this into task_struct similar to the actual
   compat tasks, or look into also passing flags into lseek,
   which would be a bit ugly.


