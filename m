Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D643606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w3EHyq6c
Received: by kanga.kvack.org (Postfix)
	id 012F16B05B8; Thu,  3 Dec 2026 21:18:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2C586B05BA; Thu,  3 Dec 2026 21:18:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCD786B05B9; Thu,  3 Dec 2026 21:18:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AA0F06B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:18:16 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1D7D5A0247
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:16 +0000 (UTC)
X-FDA: 85504690992.26.BE01064
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	by imf09.hostedemail.com (Postfix) with ESMTP id 3215814000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:14 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=w3EHyq6c;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796350694;
	b=iDq3exspMauHYCpc1UXtDkAC4Bih9vxAjAYNdAiTyL1Sy45EXLalGSZlXgtW8oCJo64u80
	G13RAwy1mb0PrGPQrH87o/E8Cnyk5O9IuU/tr1qGB7lAZJxrnbfARfBy7U2sYNRbeKm+0Q
	o/oitiRsS1b/glHFgn2NSoTkWwd7RvQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796350694;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9dg/DgqgGFu+Yc2CuhRCEIshNQR2Eon+OOAcafhUH+U=;
	b=0JWsFcbCo9GEwXjy++vRL0dnAHzPSweeNvND0/FW3C8tWN9h2t6GUG09IbSmTHGStaooXn
	JmlUNiqWswNoMuXffQxPTkwoG5A6VQZmV5OHdN1Rj76sLyHjKu/gtZKD0u0cN6hI8NKHyK
	CI/TRDm1T92jUPRygcHx41ptBYPwQ9w=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=w3EHyq6c;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67be9601f31so424255d50.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 18:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350693; x=1796955493; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9dg/DgqgGFu+Yc2CuhRCEIshNQR2Eon+OOAcafhUH+U=;
        b=w3EHyq6cZ/Vn5UgN6S5+37bpvgXc77wEyebBWassfkf420YRwUA/PvA+X+NnwQFbTk
         0sWtiaJtk3xKHqMxEThZq1eraTNYSl1pMKk8pac3W29wl1DfHEPOu5GauxVu0BWoyufM
         1ELYAu/J6Mg3zxsULGBsB+uDtNOZ4CFIJlEi0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350693; x=1796955493;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9dg/DgqgGFu+Yc2CuhRCEIshNQR2Eon+OOAcafhUH+U=;
        b=NXFonR4lE78OgLEmHCoulB2D3e6i0BMcCd9faMe+KCt1MmByTS8grLLProbhsBp0Y9
         llG1D0YxhzUvb+UukBg4UsUmkGjZIyx1WwvZupGBDXg5RbD50GKmmD2eNtaUReQtEnc5
         JSpcS7IHF0Ia7XDSsodQJOvueiwpZxATi3N4kVxnKDFJkJUK/5kehXMzlwv5yfENdttR
         gulHWRQKSR71VB1/dPC5JEDMBD8U/L2/avwbx+bnsEaeVJixH9fpBk5EZreY83+xvxE4
         t+5YvzFgg+W6L0mijxW6PeU/W57eqMztSkSRXCsKJ/fJDuwzikrKeRkcnSTJjP0LJnKx
         HP2Q==
X-Forwarded-Encrypted: i=1; AL+hErEKWlx8u1ypkTIpddkMO4Uz1f78o8VUUEQ583ooabfBhGJCS9D46YbK+Q+oIfVLFPLELej/jWan1g==@kvack.org
X-Gm-Message-State: APuU4Z+RMXiaWAJNdUrcrydBhu0sIDv0WOn3AQHQb3tAeU95Uw3Dic9G
	AyvHmrDBh0rcF3K8Bd3Qw4AKplo5AeU1Fic5vwVQXhnzBdXxT+9xhjFdQgj/xp8sysc=
X-Gm-Gg: AZFdTZcKHcPuoyucFq3tc+wvR3TZvWf/pYViA7LogfN23pvNqi6qHRO0MOK7JsUDWBJ
	XO2ZP1QJ5r/DLMoOc/dKcACu0HRvywNym9xvnir09IREfTQO8tuyy6oehPe0WuVwG3uRymakjKj
	FZNsRtfq1thTxFCc6mlwR0D/vnwH93fiTUaXfibcS5yOm3cD+F7Qczn85+q+TlXD6p/6FhTatxB
	ssDlkjSPxK6+NQsOiBUYkL4VedU1LuRc05DRxwL/hmRhjupaE5FsQl1DXY+jCRN615KpIh9lG8n
	N1cHRc4R04Gn6zP+G7A6aQbWKiPvX/VTBExwT9jSxr1emZMYOS/zda1/NBPaUvjiMLxN9kFZLnr
	UhEDttoix51AejuKiWr30uMwqDsmm65uKW3eIahQwKxxv2HJe08IYx9uu1GJbfD0bHCrkrDAr6J
	41H7Mv1odnB0hk6dONIep6KyC/mI7yvWJyvyIr21pDBQM2LjXex26y64n5iQGmu2eAvstW7dVEc
	EuIVGkn2KwievhIkNqoCeIVf7K3K8fYq9g+bDD0wVHx58L7un7p+0zaRNu8OzvjHYIcck/qVE8u
	MFRk1l7t+EUIOVqRz/L7lf7rFyfSBjhKlLC2d+orbYG51ki5WPQhd2Rap1BZOMy715/ne+QJPDS
	wWxwE93VmbeV1DMwXt7++mm32mUKa41uOSaUGQhi8S5X48YoRmwe1C+8FgM+IQDht1gFbHLiOdz
	xjZIWIDoehA8TD3+vGo/UoeAlbMUEgpqxR9dvXTJuNwqrSoIN4xuAAadyI2NJS8awGIGtb3LZlH
	sEtylQTDeRBJ6nmndrdej4IFxM2sqQx3rq1/BgjJLsk
X-Received: by 2002:a05:690e:bcf:b0:67c:70cf:c90e with SMTP id 956f58d0204a3-67f6ec8d9a6mr272143d50.39.1796350693224;
        Thu, 03 Dec 2026 18:18:13 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087d4bsm459656d50.4.2026.12.03.18.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:12 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:09 -0800
From: Chris Down <chris@chrisdown.name>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
	Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>, audit@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/util: don't let get_cmdline() stall on file-backed
	arguments
In-Reply-To: <c182f78c-49b7-4526-a3ef-fd56c1b12c0e@kernel.org>
References: <cover.1795891579.git.chris@chrisdown.name>
	<3b7ddf9df487575f1fafa7c35d8653ba0181329e.1795891579.git.chris@chrisdown.name>
	<c182f78c-49b7-4526-a3ef-fd56c1b12c0e@kernel.org>
Message-ID: <axIi4bmIfw6VkxNa@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 3215814000B
X-Stat-Signature: ydejuo1qyen1s61ko5us6ebztwpbrw3m
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796350694-791092
X-HE-Meta: U2FsdGVkX1+ZUPic0uzAVn2/Oke1YhamuiP/2rv/TIDx7A7hNkNEAHM6X9oVj+0rb9n5exPgMqI/EWtK6BNGDjt/Kw1ejeLyfUJd7kR/GMeHN/wy+2l5AwibQQrJG61aYTZoQVX524LPW71QO6XdJ1SmdargAuEt12Y24zl7+59WIPIaSBStBWfS2LBSnk5vgKkLnjarFnr74VJC9do6AQMF7GB3FKJ0eALYL8IY00g9+jICZyOLbuXzQWiw2aoR/BbA2ioz1ALom7ABUcUK/Y+nzPsbMwTKihLIV4hXRJJvnsN9NRSHOsVkum+4dVrX/3YHzL1fxwlBd5YUTPwhNMvJ47qXP4OdOUylVDQ8dXkeQ/nwkBx0MkXdRsfAKbD8Nda8o3t5K1RenF7CiYIhtoo7Puq42IP8aGyymMQv7Qx0P8RJm4q374eXZdBqm5eoj+kNVHVHXWdiqHcIoybxLuz0ZE/f6iop0hVXkKCl7guWtENdGbOtqelEga/dY/CRy0M8HGf/6Kk1fdCFSqexzUtAI41Bapk0aYRGjKw+FGE6OXW3XfkMHii1ggWMrKFNn7XuGbO/f5nqPht41Y6tzd90G4IvicfsHW5E8sS9PhlFVgkYVT+xx9CwOocyB/esxUa04ZJieOr1hntt2ezLHDRulNME8io7QbxoKPU3Lm2AFU4v/cJ2LePCHguxHdPf0Dnr/Zem3M85jCJSrmEc0xJdBKlZDPLAysA9snmhZVlQlgOD/iLwrTkzAkgMnQsZdPY8q+ozV8FAUnYfr+FjI3nhaj0nDufixFZaHr3dyQi8KzsltVm2u4lR7yNSBipULOFc/DmXSObByGP1b1SsE2ZhjQWf/sdXZS85GX0LSYUXhi7OcixRYZ/qE+WRofFQV4cMHvorPHcxAB+ScLSNJW8gBAkuW0TZKPKLfPOhwsFg9Nr5LTJ72lW05LBA8kTY+yXp4YC1wWOiNfpumFX
 X0InHnsN
 0Rc8BIHyGWu8ysh5QJfnfRFIecOVfAnS1qhru5cDJJRq3niLqYqjV49EHATnCI/MxXCVRJxNVLxB9S+o0eoCZSEA4BBY5yr3vhRW4MhdyVBHRgJLTChcHbRJcp2LIWP8R45IGAahZJHZMdclqCI0w2lepGtO2T/l1OYKXLPT946Lnv3MNLLjmoQX4cAFm6OTKwaJZzhQSaDKKBuYPdqmQk4lYiFHrIb5R7k4fFZrQfHfXsnBCPuS1drxge5sLbLxrSdODgGUUjpuaAmXVG0xI61EVKTMUGq98GuKSZeeuCZwHK2DhSRjjuWHQSa86QJ6HRqPHYU8kZtVkmsLih3qydxK+1od0vhfAk/6AdAFnzapqq21StiLohhq93Fcjnb1kcJTVudbA9Tsa26ZNZXBQBs55OWCNRrTUgidYZiV7OID+z7vi4KY/mQZD9xA5zBF46B4QLnFRm838DjHNN0Uskip99duHRsY3w3n0reEhDOsMu5/Dvl35A397Mmf+boIQWstUx29iZ4ndBS7FWwZCRNvRq9OcXwjepNsANdN9DEYJ4351KHGwgP74SgM/m5ablPvN5xy+xy/mIYaIKqtzMBUEzg6lzKdTxOC+724vXuwvh2B7mfzwwV2T5VxxIs31V1NASBmLA4uZsSoZXK+OrjIR+x6T8AAzJLrSGqGusy49I/ZQECziwVZCs6repgulAc8V
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

David Hildenbrand (Arm) writes:
>Guess which commit description I prefer ;)

Well, now I'm not actually sure! :-)

Either way, please feel free to take either patch for the first commit.

Thanks!

Chris

