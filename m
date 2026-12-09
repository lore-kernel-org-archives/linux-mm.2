Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 843F9606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 13:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h9ZmvSFd
Received: by kanga.kvack.org (Postfix)
	id 7DD1D6B05B1; Wed,  9 Dec 2026 08:22:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B26F6B05B2; Wed,  9 Dec 2026 08:22:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CBC06B05B3; Wed,  9 Dec 2026 08:22:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 46D1D6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:22:42 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BD9F71C3B15
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:22:41 +0000 (UTC)
X-FDA: 85524509322.17.C323D59
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8F876120013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:22:39 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=canonical.com header.s=20251003 header.b=h9ZmvSFd;
	dmarc=pass (policy=reject) header.from=canonical.com;
	spf=pass (imf29.hostedemail.com: domain of chris.bainbridge@canonical.com designates 185.125.188.122 as permitted sender) smtp.mailfrom=chris.bainbridge@canonical.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796822560;
	b=4pBWPezH7ZI8lA12SV/6n8rf//Ow9j0iDNznPhObYYDwLABkNcBNWS+gbqe8XqBrTvzUQb
	PgJjRgm7gD0EFjO8UMkM51lDidgbK7rVXh5maf5I/os/tPalPMcmYCOs/gYV06qtwwfDfB
	Ib0kI06+s0mH2rFFrv2GtOpoIguXex0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796822560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
	b=TxIjoeDSj3SEn0KepnuITEuo/zwWnmAoUsiWahUxWy0dvIrZNTFwa6nr+7nK3L25VqTLZK
	swONhKrNeEorG8Ez07h9zJ2EgNR2SC6lhwjpqcJQQ8L3YdNCzVsfWCwb2vjRpvBZNBWJ/3
	lDe6xBTY8kSBcTiI6qZ4r67mpEbcOh4=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=canonical.com header.s=20251003 header.b=h9ZmvSFd;
	dmarc=pass (policy=reject) header.from=canonical.com;
	spf=pass (imf29.hostedemail.com: domain of chris.bainbridge@canonical.com designates 185.125.188.122 as permitted sender) smtp.mailfrom=chris.bainbridge@canonical.com
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id CCB573FB69
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796822557;
	bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=h9ZmvSFdsdzaJsNAgZG4eTsWANCkrIGtQTxW3I1Y5t2FZYJBqVI3lKA96UKTAqprO
	 FGiAGswFHFF2/ORbZ+1A257M9dF81f74wX9ozN6orUzNOC2iWoF2Yjod9QiUvrkva5
	 jW1zwQpTVziOAHWxtgjEv0+gmkvhM/huOBZS/lKJZE14y7fVbfkBdhpHWwz9IEzCBV
	 nCDP4Slr6qR3XHvCg+khyt/WHezfU0e52jmjrf6XigJYCNn41y0jnu8jL3HQ2Zon6f
	 Y3SaZt+bxjJdhEGEvHpbMyBU3i/Fe3sr+Dhs87PelHaEQbNNKzu19kZkBmcgTB2Mcl
	 t+ccQnz3Ibxq8ZeiNu7MzKSfnoT3V7w3sB7nheCVuld2YkUlXhMBbK4FhASo+3izYH
	 hKFNSTHPY0siIs7+2QavW+nw314LD8mvP/LhQD05DH0v8Ec7lDaB1q0CsqFLiHYy0i
	 cbglN+g6Eou9qqqX0HM7jpgv7UQ3CaAH5HrjQz1GCw9ZNnp/IPeipNZpXSz0/rNdu+
	 EOypgQRrKbi5/u+ZedY+plJ9KwztzUaVPQ01cuAzIRowlqOrtUefs+oso9poiLHWwi
	 EU4oRqGx/8De0bdltxnDGxn2cRwH2zPP3NwARSkVur0FXmMWMWD1nP3yKPGTe+MRmj
	 O1WPDV5OI7ORQdA3CFSOVi+4=
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-49953abe51fso7636875e9.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 05:22:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822557; x=1797427357;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4IcntPpBb6oZYcZN6gD5cJmfr5ALaZ0ilRncc6EEqlQ=;
        b=Ui675skmy8YZCjH0RpaAwOlseuJF8SXpzQ78U/FZtpS8JUMCPdZyNS2tpwsJB6J1ee
         UUo1vFVHjAADL0XMhy377CuU/RCqbWBvl1gVzp4KQ/+ZA8JRm56e0bp9Rxk+ayfyoslb
         zLE6GapskhFsbdLfWS32QPxqKbg070R+BuqqCP8886wvZ6gt5cZzXSVkpqQuBJVtdBxM
         EkvaOoVqe2Ug2xK+eLegzaiE7ZYXttHTJDdKacUAFXvWtxPVpLqs1OcsV0qYETuurF0W
         iXeA4LykQ5M6uGI9iPGlKiXJpYb8A8c6szuUljdEcldImKMkUqW/JLzDnQmz8oH0Vl0o
         gP9w==
X-Forwarded-Encrypted: i=1; AL+hErEn9NU+GqivDpJaYY9BDq1JcfagjfYyE/z4wodN4/iWu7LoN22H/EjjKrA92r6RxYFPixgQlzk7Iw==@kvack.org
X-Gm-Message-State: APuU4Z8kJAIkY7LbcDgWXezR1DQbMezwS0mYN+x4G7v+tR15e6tf1Aph
	9sTYom3/KyuiFwrM/tKnvO85098m76T41QwMleDqfZOvUJPc4VDQBuQlFGoCwpTc2LcJ/JOPnBE
	4V5fAIEanD8zImXwQHP7Pn2g5hOEfnbDSv3qVz1jgz59msH9EKC6bASZU6eT81ILrjyQ6
X-Gm-Gg: AZFdTZc2zl5cGNcl7GO0IF2NeQpo3+WaUSWs+U5vkF0f+zdwvVjJhfzepsPGZCD2gh2
	PA7F4pc+8xA34OTmCFfhhqe9LQSy29QrRyB7TqYKEYJntMhUpwIhetj8ReHH4Laa3JxvANvFMS4
	NkLtCeoyP4HDIpKrQSSZQiLHlg6i5iBlibAjCnnDoL58sK1G2eGRrCp3Doa/Wtpw8bStBLT4los
	Tl7f68QDCEJv51+lBFKzVkplrWhhaSiHQXerXmAp5v7u0cTNcoUElVy9na1HMT1qJAEPatplg0k
	EEtgMUUdUHNtLhkBrQb2mgFPsQjAO/VrkN1vf7bpwyzmGX4KuJ9IxtISNXcWjS4ybPfE4ztBj/+
	8ysadx0/r0gsfDxnIKKJu2TlYohEhMKBaEK1OltNdmlI2HZudSLNPWhY=
X-Received: by 2002:a05:600c:6708:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc0ed1e19cmr53461485e9.16.1796822557450;
        Wed, 09 Dec 2026 05:22:37 -0800 (PST)
X-Received: by 2002:a05:600c:6708:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bc0ed1e19cmr53461185e9.16.1796822557086;
        Wed, 09 Dec 2026 05:22:37 -0800 (PST)
Received: from px13 ([2a06:5902:822:4600:2d7c:fdf2:7e43:57c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad07bsm31097725e9.13.2026.12.09.05.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:22:35 -0800 (PST)
Date: Wed, 9 Dec 2026 13:22:33 +0000
From: Chris Bainbridge <chris.bainbridge@canonical.com>
To: Efe ata =?utf-8?Q?G=C3=BCl?= <efeataguljob@gmail.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, jasonmiu@google.com, 
	pratyush@kernel.org, graf@amazon.com, ran.xiaokai@zte.com.cn, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
	linux-mm@kvack.org
Subject: Re: [BUG] KHO handover hangs when memmap reserves PMEM
Message-ID: <axlVlmQklrx8Tw2V@px13>
References: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: io1r3upe16pj15x8okwryixxxona86sn
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8F876120013
X-HE-Tag: 1796822559-813175
X-HE-Meta: U2FsdGVkX19HgAxS1UqXffXR6UKlXYxDnlosYy9jjr7vOuXM8rNjOceilrt/zKvX2wGVgR3LBTZiSpf2rX5xB6xzHcMOk+WMH0DHjcd8zO373D2RCMcx0v3OHet99bsCsVHc9uu2kPvgCxCZvzkwh8dBqgCdInaRQRjKosBA9Fg8a4uh2rTLeuWpKCvM+GlEOUiEWQk6B9mcAKijpR4J489FYmi5hMbPHYgwh0hlaLfWWbMnfs4DnubIfOKXTsK+C6n4wZIrFEZzuqs/6qNJZ+fwovEzVytDftAXLipjl8Id4jRaxIYHnJiZVmdUUnO/KE0MKPl0cvhfjLsW+sVcexIC8z1q5g85iDKtkb9Iam8XUl4IoRsTYoodCcVJZ5Rd+XB+GIVg+GNKLIPSBwz6VrsZTjks4mvgGNOgbcKUm/BjuXKeSFaQmcIJxBXMQtpBHZYCRhcmitQQzUY1jeyisxY4xmnoa5Vnskzm59VXTH4pyU4r1ybnrDdXi3Vpl4sWyAni8YD578mdPo8hSKwwDEdR1tHuodR3+PEBJ0NkAYhzIj7+SrskjRcyNWhF/dd1Fhq6ckrDeXWVESMTqlU2CPdt9C2CzCvIBwRygPM96fIoFUKyfFJ2uBHA4HQOE48cLuZYdUZuG23Fp+zv9+IJcbC0pAwueb5VVGHti/jkKBDU/Ilye47HPgDS2Iu3v7FeTU2COvsrWmC1PcpGQ0bEmSPJEr7OFfZLkp+RB44eZ5JSd12yIgj9jtwX1ZSFcUz90hbMBjJisncMjjxqMjd+YUfooync/QkcdLAbpB/Ea9cf8b6s5tV85JNJ1tPzFdl0QARPRl5Vesg5yge1GyiJ6VX+RDgNzTH8adlFqOTicuYRJixJBWPz4DzOGxkG+9U4hTTeF5qz9zXiCCAjSQeWx1S5NFixUwruMgn5KeXWHBUAOwk0hMzG0oa02X4MDRURWoygPXTroSSSgPbikVW
 6w9B3tDH
 eNIds+GZJmLDFermVyQorCCnyGOPGgTRHiob6RECHNSH9Eb99WQvaJtZv2A976++ZGegezi3EEz58eGqOZSCVDxIDSpsmR8mn8plhAsdJ5W9n3n7ImKUAOwAvCJPhS9T8UZiw5zRphWdsXTKn2j8w3W/I62MG7vFQrCKJFK05KJbBJcLL+FrK5DlJrbvbeWiLM0GmkT7w3CQveIABT1rPGeRrVjZOWNeO4sPpEgUj4EEyCfDCA+inLTheJKy0eini2EBZ69tM4oZo7VduZN9AgqaAYqsqTPjdTsLVPj7RgGx8/A4m/htv4bx+c0wurQccCgrgWPYcldd5HUiKRXRhvPuioNozUcfBXwPGZ2Cyz1lKJhH5eE967VBTyBdsu2ubH3QrYWotOUqfhMNvSHBldvaNYHZIeM1JRt4FGWzYb5GIwEmAqfHQ9fdkC/WKHoETbgGFmcze9cHRisBoviqI9qDdmIIInWXk0T5aGgDEGCeZpTT/4tnTloyrFbQMLBHpobx9T9x91U9ahVEczbMC5CJxJ+/fJEyX5SEoeEehhCDuuoFsespGILKrK7dZAJYOLhRejqLsl0ehVIyiXhWC2SlHwg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:10:30PM +0300, Efe ata Gül wrote:
> Hi Chris,
> 
> I saw that Ubuntu 26.10 disabled KHO by default as a workaround.
> Has the upstream handover hang with memmap= been fixed, or is anyone
> working on it? I'd like to check whether it still occurs on current
> mainline.

I haven't heard anything about it since this thread back in October. If
you've read the thread then you know as much as I do. For the purposes
of Ubuntu mini ISO, the workaround was sufficient.

