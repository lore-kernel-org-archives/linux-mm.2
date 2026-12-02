Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABD3F606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N7ApVI/M
Received: by kanga.kvack.org (Postfix)
	id 7D8556B064B; Wed,  2 Dec 2026 14:01:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AF146B064D; Wed,  2 Dec 2026 14:01:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C5AC6B064F; Wed,  2 Dec 2026 14:01:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 476DA6B064B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:01:57 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D73264044D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:01:56 +0000 (UTC)
X-FDA: 85499962632.09.A2DB00D
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf27.hostedemail.com (Postfix) with ESMTP id AA4474001C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:01:54 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b="N7ApVI/M";
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf27.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796238115;
	b=ZhHmlAthriKWv8we0vt+jjcXpn+IFgBSq9DHkQ8T8OTipzx9PMlxcqsSO0L4R1cb3p9Q3b
	Wgwvc1GKaJuOFRW/wnVbeJ8YYbpxhe5hLQTakdNBFI9fZqjOq+nTmpXQFwjh5Tc5qsi49t
	xidpBDj5YBB4Wpa9m4YKhm26bjjb1Pk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796238115;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3/CVzTXrtSgywVumqpOqvFEflvRgmNKU1IlN3kjtUL0=;
	b=J3tDMTq8oN8mBXInG6zh8Mw9m72H0YQLrdWXxLF+dbWZJArgxekulq0Co+6nt4KB/jN+3c
	yfACPnaEPVNQ69mdL/C4VWcMhhtvJxUoVGp1nS0FidmXrglwf5hHVdO3CE/t3mhwpElfP0
	eqYkkj+fKgdGnJDTPwM0T8rOw+A9t5g=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b="N7ApVI/M";
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf27.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so104807305e9.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796238113; x=1796842913; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/CVzTXrtSgywVumqpOqvFEflvRgmNKU1IlN3kjtUL0=;
        b=N7ApVI/Me6H26fn/dBkFaTHoLuNkhC7wuySOpotiW4E7top+ULz61sXbHXlb/SC0u4
         WcS49oqCXwMjjTounBeE9Y4+oxiWhEFpqPLfkErI7WaPWOuepATFmzSrHvDtSYhSI41g
         5MP/Rrgy15mxQ4lzENRua9IJCyuuoxOo8n/vVOtepXcPbSgO3nZpv4OdN/6gKRJL68fI
         6ubR4OmghUB2YCO0V0BK52DaqHY8IazLtM0mrYAGcX3lNz7NtRy1FMuri2l3qyB54RlC
         qrOHTJ7aPWbTFaDwjAaqlzReSLkgqQRsqF5qlFPTmmzad+1cbzWlopqMp0zsySYYweiH
         Tkag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238113; x=1796842913;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/CVzTXrtSgywVumqpOqvFEflvRgmNKU1IlN3kjtUL0=;
        b=rlnmipqDKwCZSJLPZJEmDQ5QFDhmrNpySEqsyb0DzdNXQfPxYmCA5ajgXRwN66Bn44
         Z5+H8HH3CQD/NsRCuwKmYM4JbmogIXrRjC6XA2P3C+k8XGJjJrOQBtLrgthosb+gWsXq
         7Wyb8kjoAqaAxwccFB1dWSPHgK/Gyzjpvm3WbqSY/Y92KCL9CcHh80rDPGyc/g7sfHvJ
         VkfC8YsogmfeFq/35cCbVKBC7QNMxkimKpinN0mObWmnLeXyJkJ9etXayidb2wGLTxyJ
         xoRaEDNOrJW0LYsgP/yFBmzfFipL+GIR/SADtXOZemDumIxyPh0HIx7TRxgDsoPoWi0u
         VuWg==
X-Forwarded-Encrypted: i=1; AL+hErENwHRwjlU4YpR4btY7tKa3UTkKaM1x5Oaoq0oKJ+rSIBVn98PfQxTrY4Qi8W8IgB2Ke0lE8CCKXg==@kvack.org
X-Gm-Message-State: APuU4Z/A9Dqj8WWrCHtwP0lRvHha1HDbj1agFzlu4cFuSfZdjSJSS60S
	7Gm5YYJeR9V1HnZeG7iL/tffwEVDYutovM4yPF7QEBQUn2tJwfVHYrxHRlimmNlbR9U=
X-Gm-Gg: AZFdTZcMgZPzzClxDsddqNcddzPxDbYn0tVet5r5GAf/z93njqA8stgeKsE/4HIu6dS
	u0Ie0NiD+8budHD5bVqWKVYKH3erZRg6hZXqJp3zr20zjRveHLl7YADv5YF0PQDY5NfDjPgfpLN
	NhVjCVP6fBznf3EoIo0L0kn2C5rYtSsT8f5hVjVvjFSClMrRpMCD5AHsyfHEaIGL6i1SB/MIaF2
	/I9Jxv+DDPOsh6DmHCWkkMrzIBrkh7hKo3AI0Crn4/QxMQh+/2auRgUfvz/F1TbvL/ppE1KibrK
	vJZQ5V4e3Q6RBRDlhHovvMbEACj1Ia/ezW+CMcvizLFySqxZkPJXjl0tpsx2FSk5DuFsOcv1ojN
	Fo8WTfeBxz1SFwP7ehBagGIL6zCkdZqpptpfoiLUXFBEPX6uAAQIcoVGzEBmaiR151GXfNWt3fD
	+8sVYpge4IyKLDGaf8YMBNc79GaUO+GLprT0/ibghS4Wp95SSMomrKfnVqwXn8LTpyME8snqaDg
	L/56bnAAkpgUBCz0yXShrvM8I0aB3dPCz2QXYNoHLwqbUMkHJ/0CX4ZZqplRMcd/fPFwxA0sKQL
	tLGfIN3HzriDg4iXoAzmWY0qSSFmI6uoBN8Ukdk=
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr775913025e9.3.1796238113446;
        Wed, 02 Dec 2026 11:01:53 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbcf2c9e64sm59801215e9.3.2026.12.02.11.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:01:53 -0800 (PST)
Date: Wed, 2 Dec 2026 20:01:51 +0100
From: Michal Hocko <mhocko@suse.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/10] assorted oom fixes
Message-ID: <axBrH2pLIMsyra5e@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <ffd9a13b-b171-45ee-9685-11f5acce97a1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ffd9a13b-b171-45ee-9685-11f5acce97a1@kernel.org>
X-Rspam-User:
X-Stat-Signature: 5i34hq3s9jz91urw8o7axdihwk44fbdu
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: AA4474001C
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796238114-615757
X-HE-Meta: U2FsdGVkX1/TTX58CG6durMgjwbXD2QREd7O3y/qp/35akFQ+x31xiHzCi3jBTE7UQv33KwCsbrhXuvXq373hoXYlB8/4t3F13NdVsmSWqhMBBfD431+PmZkU6fgocP2epRkDtaZXTum+z8eE0QXU/KR8Zj3rVP+qB7qtxMQQhc7QtgHOG8417haU8QfcFmXOzm3EfBY/ZwfX/FpfZ9EhPFXc1h9UnIwkMb+ndwA8xEkTNFjayi4VWp5ec85R77cRh2FvQRQ9kgK6knzwadzUsPhh6fjpXunHM4XyP8d5U2lKSiGzThNFXx/5DcEcLieyXowQNSvq7899FbkC+nAWTlf0/xMzYR5eHaWS1FzE12JcsgpgzknMAYf12vLUnLPV/XxdVm6hhOZSJBhBT7e055GHg1BiK38/QBqTWYWqFoCHd3caH8j5oeHgAowqUd8d2v3d2gBMyLMGAgvqRkpFUKeohx8cw8Y3WcsFv7cxbV2esrPxjh6HVztIG3P6aGkaPfKYxAQEXEyS0lNUgOJec1/mKCfolZxXtyvks1a79OmFHm97ghr4xBQCbbNLu5NjDiy0gokz2kUyh5qisrMRADiLg8k/qveQTAZbkOu3ItSvPhe/AuKNQWtARhldrk08RFCNfuAzfZWyPxkFeVe0R/EB7NXMEUTQ0EZmez+/rvqGJN0SWXdw36jiqLHmcJ7fgk7otq1UfUFTmnxFydhcfAdictTMrkgRycF11CCjxYglYilGBmfF1qUro9pWy0HMKdjCPiBLmFVHAn5+XOoLr6buzuYl/xnDiL8UNfMT52Ui3F5BwP+0PUnulYx0b12uk8UMwP4Gmt4bJL1PgOVniEHcCLqxClAdZakjIaYQhBy/JYIKIptO7QWidG3rwK539BNwKbq9U5nUwZX1kqsW01o7uut1YR6kD2cRk04Fytdv1SwyXFtTh2grG4gXLdGrOPvghnG+ZbINGTsCdE
 9b5xxspX
 YU5xHEetR/Dhsqo9CFk0gNaveOfxE45bOeWsBBwNZUUiP6kiDnqioJ43DV7CAsYioAYcLeA1t8zGBHnKRUk6EXj+V0hZf5aHEBkDmm0iEGyJHObSIkm549UF9c1DgATNweX5KkFTHoUdY60U0z3tQegV1QC1mAY2L9y4n9ri9ukQPt5xw5TfOSA2BOwTGlhPNbY+z78VFThPMLAT5MEUfD7HlJ38Q9UGsesgNjKS7EyCOsGhyYF5II9g5owsuyqcvx8YAHTHRTquaGqLFBP0lITe0D1KffjQK6Th8F+1x+pZxkpVYBZaOY0LpP9Pp1Y/WvVme/OESEtemKp7lDfGwz+nF1R3sL2SdJD13jqDUGLa+2BI91VDVe2rcC33jqXvEfltvwVPMN1H/aaWHIATe1mqQ0joCu6Wepv3ihM8mnXr2/mLgiYYSt9HnpC7SGn9at1s87gMPkvh8+u6cCjgRQ87SxRBvL6uEA61+YQ4WAs5EsXQJ/c+0CkoMBGEB1daWTiMWn8cLY2oIRyd5b9QuwYoJp5hyGTBv76VRoXxj/pVe5vct0LNp+4pO70OOyCpwiy2JSRpJMZ5mtu0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 02-12-26 14:06:16, David Hildenbrand wrote:
> On 12/2/26 10:53, Michal Hocko wrote:
> > Hi David,
> > these are assorted oom related fixes. There is nothing super critical in
> > there but the patch1 is using a potential UAF for oom_disabled (v1 only
> > feature) situations so I've marked it for stable explicitly.
> > All these are based on Chris Mason's reports so thanks for those!
> 
> Thanks, likely best for all to go through Andrew's tree. Unless this is 7.6
> stuff that you could take through the memcg tree?

I am fine both ways. If we should wait for the next release cycle then
take patch 1 at least. That one doesn't have any dependencies so it can
go through either your or Andrew's tree.
-- 
Michal Hocko
SUSE Labs

