Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFABC606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=PMPDNzWo
Received: by kanga.kvack.org (Postfix)
	id F20126B05B8; Tue,  8 Dec 2026 21:03:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF7876B05B9; Tue,  8 Dec 2026 21:03:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE6096B05BA; Tue,  8 Dec 2026 21:03:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BC9516B05B8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:03:10 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 19D8D12028C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:03:10 +0000 (UTC)
X-FDA: 85522796940.27.EAE0614
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3CD7D40009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:03:08 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=PMPDNzWo;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf27.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.170 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796781788;
	b=z3lb+QkXvDrfUfCXj5T4Suhk7RNOtQs4z+Ecz629zQsvm8eoG1HC3vul2wHkrc3W8wuwca
	X4MMC8Hue87VGxuQz+4KtkPAc+zaggCVD+XoNQZm/ozqT3jsoo3Fg2OI8lzis3HsNv0zKd
	G/5gw2Gto7FpyKgFGrtwcWZONgfRRXk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796781788;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dSxTuosV+rhOsczANEK3iLG2vtpAPg+MiyP/kHxk1WY=;
	b=eHfF0B0dWjKbob81FF4/koBe6ADa2lHoDzSbsFH2Z20baBgsU/Rq9jyqVyX13gmuy4J4FO
	1w6aWtbl3ji34Io047e15nYB95kpn8dCvnZMyKBMx2I4ApqeoyFhxUB6XznPCqJJ2k6Uu0
	cklqHq2ms7Sene8bdLrZvX6AoMP5xxk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=PMPDNzWo;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf27.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.214.170 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0918f9e6cso1999325ad.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 18:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796781787; x=1797386587; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dSxTuosV+rhOsczANEK3iLG2vtpAPg+MiyP/kHxk1WY=;
        b=PMPDNzWows4rWkoo2zAqTls206mhe0M3PI6T0Iid3NNa3/fR3H3yHFBbrflIbbNacT
         +dEkBMhuG1Mw7E3t22rJtZJd0o3sBlhaLj1lweIJfQlg5xrWqhV1mjVq2ANmfd0qm1oF
         ULqd7Tw4dxdK8wRGUzoddqWyib5rnd6c05tjI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781787; x=1797386587;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dSxTuosV+rhOsczANEK3iLG2vtpAPg+MiyP/kHxk1WY=;
        b=NK4GDyDiQslPayfnk74WNevt6HkiGBNgK5odmdauVUJ9VWDBYGQRobzQRi+hzs3bzV
         8tNnbZZS9eHH/821mU80O/j9yNNV7GoeqGJWYIEeWSDKG0czDNzWwBx5r3ZwAclSW8WJ
         HbgQbN3ozPCGk6IHu+Q36dLFtftq3v4maYTQ0YaHWpjZjVArRvQbZ0Z9S1KjULRYdfwL
         gDlySnbTD4/OuoTGOhmmZwD7d2Ko2K5szeegSgb0G9o4LT1qe7ip9Xyo6GjzY+I+Utge
         DWe3j7SXyV2gkUK5oiFLj5yswzStTwK1Cv4yT3LRcCtEuXSoQg3otQh6S1v27WnicluL
         toiA==
X-Forwarded-Encrypted: i=1; AL+hErGcz8EtZqBdIklw7YoAIk/HrFD1guZON8wYW0lfZxRMyTaQnAU7ruaKfgAobvTYOV9ufWyGFyMxKA==@kvack.org
X-Gm-Message-State: AB4q+uGDzZVSTjmxyAozDq+/VJ5r3BW2CniamtT0yZMlQn1u70WqVbO1
	PHO5rfapJINtBlFi52bJPx/7FqWgvNRp6lRCMdQDXwW7mo7mIp3eSg6u3uKAh7CwsA==
X-Gm-Gg: AZFdTZfIi1PXM8xX6vhZxbiuLBQAw13zk7TWk/5JDrr0L88g+pJ8lFV9JJl6LpJKQx3
	/r3eaUTBQZ5DOpoJCzey+6S16WStl0hez+i+4vifjaVfHNPdauzGNBo0l6GAZpXC4eoOr6R5bEH
	YomedvwmPOMEw1KBDEYwOCVVyHxeMt9CGbCpAMEqJ1KHTeVIdN9lOrNtQXDrdjHjWu/1nA0Gt2M
	6oBu31dJVqgW4CzCBAS+2jvb29ZVMRDDS2SXp7tEm5yT5KBZ3X4/yMxnQZmnhZCR9udWizp0xQo
	xti56jsqMvP2wHXdf8mYRIm8p83nJGgWIy0zcOZG5Lfn7IpVKOE4ps0Z+d7RrgwnuGrzBL7jhVv
	dXokeGmFwPaKLDXDMgFnVvRLGlJzUalsqXTYJVhr78bxDCk8GcmPxj6DM4ULkPY0fLyt7jnAtMe
	+j7fTzZScBS7kaDqZ6Mua878OmpjEHAsU5JIZioUnc1O0JSoMNqLB9TfFHTo6IiLZuFUr8twFa7
	c3YHn4SdwgPN5qePVmFveXihKGfW29rovHuyPpC7tP7Rl3OwBqQLTg0ko+Y6IKXGRyrsx3w3Iyu
	nTj300WswX1BnI4v8kHZtvFHSE2wkEwV+WdjAVVYUEbA5Foxdnk5OSrANNG8w8I1okE0CtKbBw7
	ck0PwGY/w6b13
X-Received: by 2002:a17:902:e54e:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f42c34b574mr13239755ad.9.1796781787105;
        Tue, 08 Dec 2026 18:03:07 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dde73sm5172455ad.46.2026.12.08.18.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:03:06 -0800 (PST)
Date: Wed, 9 Dec 2026 11:03:00 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axi2jKUf0NQkPjeR@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axiIkDkzZaxRyK8-@google.com>
X-Stat-Signature: huxcs8416ckptdeiiuj3xdcq3rmxuepc
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3CD7D40009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796781788-990086
X-HE-Meta: U2FsdGVkX1/OIV0tZBr8FVlM9v0EIj/WUq5Uks4Zy8BR5kMWpx2R4MPo+PntQVOzp+cJ+FL3ZNxMXud4lm8rJkQwHoToZ7Ap2EBP1YgFcYJlOOXyLoXFm7PAd0gBiU+m1WFw/J/TQ7MCKpJi497Y+WGoRsexnB2zqyKhCn7fbkPPcra5Se/6trzo7F/clpB2z4zKX+mFHFo2w+bmSme76uxy49oyNofxgF8OAaQp3EsIZCciJ3/sG4KENd5aTTUd39FLbdSLOL0GaOl7JQnhM2vIDc0zVxre1ppznVVLlrRhqgl5IGbnb5Dcq1ELXaWTNs899gzcfqP1EZoJGObgBQCVBfv3xVAw5a1qQ0zL1aNaDc+98zeC0OgQ97hv58wx5OTBoixvgaDBQIB97yHxLUn/HNLz2kgvBmb4DaXo90mko+20jufdFEiJE2/OQd0P+8Juz0VMvegfH9VRHfjx2GJbzObrYfempQPi+TkqBA4wiaaINC5n/g9Y3YqR9Gco5pLgBCjly27qBvicB/htVzKd947rrVcoVJPw9Qg6Irukxa5K3lUY6viPjxcT77dA3xzyQf/84twmm4Jug2aKdUIaAsUyX8nxw6Pu+A+Cfx8FpnLfZuVkkciM8PR27nVAsjpeQ13jmBtm1IPKFEMrilOmCKX3Hmyv8S3WEXlEW+D8FAFU9aCPcrSThKo+65Bt+f9WZ/pMJGrU2PJsvHNFCAeOMv5GZLlRqoQh5LKI60IuK3ZIXdB9dIoDF+OJBet4G5sMGP4WoSZi9bcWAxKjrwSNSa75w0wG4ihrT82zRsuieDUnNZX5jbxFvxIBWx8RgKfrioAUl6hTfHlrbqjY4Rbm0U8498vvp/fSnTO+iHF0VrSdmC8q7P2crUm8lLJdJVVYmkchgpqTubnRUakGEuLvCkw2TKKJJdaCvh5srYDAfXkyjHHuPy5LA3TBnreTIbG0X3QJJCSy0vee266
 pfsPQxTx
 d6E0kLh++0b2IVXtmZMXUnqQL/uoaILku0GXLcnXWZ1H1e4Xh0RULBve6la5ZI1VAF4oe3wQOehbtoR+VFBXsYxCP0dKvBwBADw/n0F6voxMYSXRhOhtarmxiDJZ5UiR6kzIC138+JXYw349ICz4eK7dYlfev+HlnJEEXYdrALuXHCTzOLMhGQWlZxX80htn/WHxVEzTdCQRw+CssKjEG9EUn5ixMBTOuPdiuyi321r0cbQXlsjdzSuF5NNcS4ZOPMYVj1dKN4sib0X+2Tr5RcgpSrJ9Bh7m/o6OsR2luwznq2hQueZEfoFFTttATXP5+/QoakeAHhBV1ZYnzaeivRNWspAbBDVse+0fwXxYFk18/GYVpwv54DutySQM/CG2kHidcq0n6VqrdpxwA8hpdpfGl9qeyUwQn+xJQhatV4ZnNdkF0uQ2tlPsjD3jvhXBrHzPRmxDSRzjiG5sxExV/84Y1W58jkUUDtWx0BZi0ciVdME16aYhI4mucHS6a2nvnkyYWlHLYdWcDQ3A/RGlNgXe50zJRhNkKHxqMQ1kJ3os3EYCLZSTPQMfgUwrLsps8svMCKHeJs15bylWnV+9U3aXUqsuRywTg+XMGKvjWRgsTfGBGtENbW0niH+8KVwlevy3SkIzV6m+wrKFF6W4wdHMzUw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/08 22:47), Yosry Ahmed wrote:
> On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> > Pixel 6 fragmentation numbers [2].
> > 
> > Removing the shrinker avoids mid-swap compaction stalls, but without
> > any automatic compaction we risk regressing memory footprint on systems
> > that do not run a userspace compaction daemon, and on systems that do
> > proactive swap-out without hitting memory pressure (no shrinker
> > triggers).
> > 
> > Replace shrinker callbacks (now removed) with deferred threshold-based
> > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > configure or disable it).
> 
> It's unfortunate that we don't have sysfs knobs for zsmalloc to set this
> tunable there instead of doing it in zram/zswap.

Yeah I also agree that zswap should have sysfs knobs, just like
zram does :)

> Should this be the first one? :)

Let's think about it :)

