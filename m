Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09860606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 17:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=kkoLJ6qn
Received: by kanga.kvack.org (Postfix)
	id DDD0D6B05F0; Fri, 18 Dec 2026 12:58:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB5616B05F1; Fri, 18 Dec 2026 12:58:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF1416B05F3; Fri, 18 Dec 2026 12:58:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AFCFC6B05F0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:58:00 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2DCF6A841D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:58:00 +0000 (UTC)
X-FDA: 85557862320.13.134FA7C
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3EA544000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:57:58 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=kkoLJ6qn;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.181 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797616678;
	b=1KMBvGDi7xYXb2yKjBUQ0tDPFsyAhMNkPq7TZ+W3UAX0QdYYhd66mr7O14ZhQe2tJRnezb
	lGVXnEfFfZBtDFala7BI89tBza4NGENvFUo+N2QoTW9qInRcwVCYVuLXAlnjjWaiR+Qo0I
	otpqSZmPQgjjJoOa62xRkSptvrU3NmI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797616678;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5BDmktjZ5hcxjNv4eXkSGq/7DMi+2GhHc8gPr174jaU=;
	b=qTmRh5UGBEjWBeDkCOr9xvxYqSIV4VCscp5ccq4da2jFv5OlC+j/IE6o1LSfH0QpxELYcj
	tzedyUA7Kh7Rr+BHOpbBTHanTDuBRBpBwegQ0mOmAg5Q+bXgi3bAfma5ZXRpjVdeX+N70Y
	do2/zAvcW1TEdmqS2bvryAjEVvgU82E=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=kkoLJ6qn;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.181 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-943e8d35f74so236108185a.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 09:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797616677; x=1798221477; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5BDmktjZ5hcxjNv4eXkSGq/7DMi+2GhHc8gPr174jaU=;
        b=kkoLJ6qnUn4IJXTREJrZjpfynolwuA8UJruSpGjxDPmcq4DO0xqm404OAzR3rDjHwE
         gdXUbchnF6ckk+4Q5cIDaHTF4iwVZQWwLYkFlFE1aT8Xobm8iL18mT41WLiz4iwT4NfD
         Y9E1r7W0yeIBKYYOfTtUCpq7vOqTOuUQomGat8gy+AQL2l6kyG5ev5pgS2L27Trqa47z
         Tvx2cGu4dkLCrJvEmLJr8zvO08rGla5WdDGgkv4u3IiyeGuE1VnS7SmugtqW8YECgNiC
         v01en1NUbd6KhgoYK7l9hpe6PQn63Dpb+Zdsgm03vWOvLFy+ywxzqd54VBTGoHsGMFMg
         uoRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616677; x=1798221477;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5BDmktjZ5hcxjNv4eXkSGq/7DMi+2GhHc8gPr174jaU=;
        b=ithCcO28sAyI467cbHbHhrFoGmO3ETaPvkTT7zxGnz6DMWQwtv+rhONVwv52U5WCk6
         fBmUoNJtejO+0GF5N4FRMLAyWpCXUMR8PpUPX0rLjL6juPdC2nuzFtLp+cJFhKEm74J4
         XRozFxaEpzUnRIeNAAkvgzqJLF+gwmnjs9w+1RWpH5T/kpEtPl6OMrdDs6iUY9Xvlly8
         UgBBzwBz4Hm2egVbJFhhHBQ+VjTUcaFBSgcnthu3PVy+r9T5fElTwV8WhiE3kfoW7Dhj
         ewx0glnQCDRsijqcCzfNooq4iT6E6D9EDw/0e4l2Tdzs7ckSpZu6M22llef391aTo0JH
         f7Sg==
X-Forwarded-Encrypted: i=1; AL+hErHt9IlRjqzDx7jgcDkaZE1YrEuAmCnvJDfssYb3kN8JShVX32BTmM1p74SPoKq413gI8qfT+R+i+g==@kvack.org
X-Gm-Message-State: AB4q+uEcNSTnBRNxmugiiLXAW78rK9GW2mf6xHIUK08303+JGmjg2EbE
	mrauZifgp7Z/ier2Z0XTX4JKqNDOy5DPQrWd+jvKE/whcVbRhi59LQCki6yJlek298K57Ez+nmK
	atkz3
X-Gm-Gg: AZFdTZdIqO4j25llvgsQE3cuhsE6vVMg1fITZRsstqfQhaD/dI13j978Ixqz/nkrz0Y
	SPmxKYDTePqlcEgH2HobFs1eu11BPfV27JO8Cssp6lfw4XR9eZ1pF/XqItyLIiNx0QRohq10K31
	yp3nzIG9z5zxfEzRdn33xLGaaQA8FUziF+pRAIfugNLuhviI0+r6Z7S9P5XQvJERG/xvHSTNKeb
	WTpPnLEBwkq3b2bLgmpRUCcw6abopv/NI5iqtMO57F++O65jdVRMcjf026kefmEx8rLt6Y0MREl
	q750H/GEGIOSrowbho14cuycMxVfpMJ5kempkWY9/m8aiLM56xHPBzukipUZz3NPq8/8XBUqJvI
	ESlHG8l10X1tjNwQNtiPLu1duaYw5iptp9jzVSq+Zc+K4hxWMNQ9pTjeUlCRgThOexldRlayezy
	gFjyWGlfRVsAn7kbDkaRZSZVYmD1pJOzAMtXpBG/qJBus/XkuR9XKIRE+v5zHvFIUObJqRAb1PA
	n/voNVXMcUP0rV2H1ycnllw4ANU5y7Faw/YN9fqPSZ6Y5mRe4AIquezWe2Y2P7S67sZEyRFmOYJ
	pjDVfiJ7ew9XtsKlIUCJecvaT5V/H5hFzImnZfks/DwFc/013RvdDm9p9kqa8Ok0epY9C4h0NGL
	5ukhiHegsxXzadZ8x45D/3fyFSyY=
X-Received: by 2002:a05:620a:2995:b0:94a:96e:82b with SMTP id af79cd13be357-9504e682f7emr594782585a.51.1797616677223;
        Fri, 18 Dec 2026 09:57:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm710060285a.8.2026.12.18.09.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:57:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 00/14] cxl: Add support for credit-controlled CRAM
 (a poison-proof thin-provisioned CXL compressed memory)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Arun George/Arun George <arun.george@samsung.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, linux-cxl@vger.kernel.org, 
 linux-mm@kvack.org, gourry@gourry.net, jic23@kernel.org, dave@stgolabs.net, 
 ljs@kernel.org, arungeorge05@gmail.com, vickey.nitt@gmail.com, 
 gost.dev@samsung.com, Vikash Kumar <vikash.k5@samsung.com>
In-Reply-To: <53a4eea2-4260-4c6b-b43f-a966f531438b@samsung.com>
References: <CGME20261217100644epcas5p49f8e333e0c63471c9a221ef170536290@epcas5p4.samsung.com>
 <20261217175353.3734845-1-arun.george@samsung.com>
 <c105b76f-50f9-4820-a40e-6e868f07c30a@kernel.org>
 <53a4eea2-4260-4c6b-b43f-a966f531438b@samsung.com>
Date: Fri, 18 Dec 2026 12:57:56 -0500
Message-Id: <179761667625.3888756.18088937623948694625.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: jwgss13hcxaimdpnt8kfctkk3papgbzb
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3EA544000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1797616678-940604
X-HE-Meta: U2FsdGVkX19H8LdxcYXaMXZhT+Rzn3gUZGXL2yxDuoneGQCrRO02G6vuPA5qLYIYE2lcwnONJrYTmAIAZznyg9VZ5kklm33Gurqtue3JLawJXW9I1qzGsLNOXlg2AZyKRm60e3Z/ISLuyY1NM0BHTLmhBoYTNs562bx/yYPHPLM2cSMTsrefSqBA7fA1hi3wVx/JvFXQskQdJ8uZgpbZPIiR2jXv8hM7HFM/kD3bOx3UTynoQfsG8Gc82y5OXwYw8kJnt6rjFgIRH6RYrsq9xzowKcR+c2IW7qmr/rJho5ksMqg2opt9cdxJ27aDDmYP3Tsvz1bDeJv21IyF0AINrNK59aMTywEJRWpqGQC88pVDRFu3saZ5KFYFib+F0tJ2GDSj9fbVpVmvve4gZAeuVGIpEAY3iIu8N4ceB0vwyeZ9O8NokExxTjSQQsos9z0P8bJ15HGlQQM9qOn0NHS4pVBQAKIMFH5LQWPAyyB4jD8ohXT/23S27dkY+YFC/u3mSXinhoCrnnWZewWB44vEk2aimQwfM627wDPUOZbljeZip8Y/H8QT+bScKUIGLdXz59AazKCzEipMtQl7w5xrkJxnCSl6K3jvZMExzj6W7sBa46fA38ZJM237ARnUQM/AeTtq6gHap7U7vqhRAlzFl8pesif6s2jNFJEwjqyhDC1dDvWQE2Uo4Rci7kVegzEtd00BIxI/3qVzCPD5aUTbTI6+5lSE507qFss72Wd/EsdGnMqgo/uPd9+V+1CWMcAoLsPj1zer5YKdOjzo1kyHe/D5/kAsyXs5hq3P+CnnUh76lVVg47sSNNXhqaGKMl+OWyVxMNY2DrAfa+nMSob17oV3+9LVDLwfbMHcjhrq470DKs0o0sJxAMxEA/EDFwehJiePa3PcOVsurZK407rb4JEjg2nDxeeqhTRPGGQh3wMav1Z954MxhFQR+SlAxtu23UaBUa/yEY3Z7B5OTeg
 vS51XHi5
 6SRfi/I5F0nkO52L0nS0Sg+c8keZusNwYSCe/PemUycRBDl/I+p9bGY/FiZ9vG8CU3qNGAIt9PdGlzxvMY+PqFH38+ku0KpFB/5mftSsV5KEePJF9Ydi/VvIEpKt/OJYcnyZagkpflh9whepVCGHeNifoZl9Wfg9mMh7jKHOv+PQovIgpHHA0aCEYXB89MWUO3+SM21HogcNcPYUB5n6z2+BMfMK2oNFe2gYJYohvgzyyPxeGulCf2/S/kk7prR5znzBD29wQ2e2zhD2LtshWbxuDYJqpa9Sj0HivJTt/STyX6gdLQxKCCCJLtCc2xtH26AYjBtVlDR/Z9ktNPWk9g+I/IKb0trqIL+xdHRALaWumeg3OfsWczJy8QlnNk/+H45MJEWDd8r/7KMwouGpWJSNz3G0Et+L1/NzFLPFFsordrlIcyu4tkHFF3+4QNPxmI9zpOg4bqbdoReO+Qm+6kQz59+3tm6r1/vLSdylZN8B1/9pyH62qa5kjrNxfkn/OSwgQtKtHLWHQ+0LmymJp65eGbcMeqtbqnLDmBiHGq8opMct6CH/lfJbv5cQFlzgB9kwz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-18 15:02 +0530, Arun George/Arun George wrote:
> On 17-12-2026 06:40 pm, David Hildenbrand (Arm) wrote:
> > On 12/17/26 18:53, Arun George wrote:
> > Hi,
> > 
> >> This RFC series adds a credit-controlled infrastructure in driver layer
> >> for thin-provisioned CXL compressed memory (CRAM) devices. This approach
> >> introduces a device credit based write control for thin-provisioned
> >> memories. This work complements the 'private node' series [1] by Gregory
> >> Price and together they make it possible to access thin-provisioned CXL
> >> compressed memory safely.
> > 
> > Didn't one of Gregory's earlier series include some CXL compressed memory prototype?
> > 
> > Anyhow, it's not a good use of our time to look at this driver here until the
> > private node work is in safe waters.
> > 
> 
> Okay. I acknowledge that private node work (prerequisite for this) is 
> not merged yet.
> 
> The intention of this submission is to:
>   - argue that there is a safe way to access thin provisioned memories 
> without having the race b/w control and data planes (it is the 
> difference of this work with the earlier ones).
> 
> - argue for certain interfaces (demotion/allocation control etc. as 
> shown in the work) from MM to support these kinds of memories as private 
> node work gets merged.
> 
> Hope it makes sense.
> 

We are starting a bi-weekly working group in the new year to try
to discuss the path forward for CRAM, I will make sure to include
you in the invite.

There is a larger desire to make the writeability more dynamic, and it
makes sense.

Right now the priority, as David said, is reviewing private nodes to
make sure the base series can get upstream.  Otherwise the follow-on
work is dead in the water.

I will take some time to give this all a read over the next month.

~Gregory

-- 
Gregory Price (Meta) <gourry@gourry.net>

