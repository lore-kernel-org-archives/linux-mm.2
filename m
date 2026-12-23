Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3528606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 21:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPmNn8+8
Received: by kanga.kvack.org (Postfix)
	id 0B2F76B05B0; Wed, 23 Dec 2026 16:06:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 063B86B05B2; Wed, 23 Dec 2026 16:06:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E955F6B05B3; Wed, 23 Dec 2026 16:06:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BE92E6B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:06:33 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 20B31141D4A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 20:59:41 +0000 (UTC)
X-FDA: 85576464162.23.0AF5845
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf05.hostedemail.com (Postfix) with ESMTP id B57D910006D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 20:54:19 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dPmNn8+8;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of francesco149@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=francesco149@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798059262;
	b=Lrnms8JnyB8kcKUJBG89cL/9EzmWDG2VnmX+9xGVGs+AtmlHgTzE/MqXb/4jof+K5KrHJI
	CTaptuNKVoRtbrUj/U4USeEG7B/zW9eCxTSsOxdyMRjdqziS4B1r/GMoDBqieJD9SKqchg
	OOm861GhI8u6tsSxvuWt22GqRs9rOdE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798059262;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
	b=Ds5f+FvgLh4zbJjFdojOdNxgi+Oaxp9osjg76O066bNQPR4h10eQc1R3x2cRp/JYMO/NFd
	VGpQRh6B/nYg4UmquX0orPndVVhiKoy0txhYoM0XdYCKfQLJBUgOjL4ygdpBloCeJJgJZf
	Wdqn2lg7jlMQU3BFdGsjrCMCOlM/a8I=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dPmNn8+8;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of francesco149@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=francesco149@gmail.com
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so1052489eec.1
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:54:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798059258; cv=none;
        d=google.com; s=arc-20260327;
        b=qW51mU6OTFqLD18ODBhF/lf+aWxWgKeFAsh6J03CgnrxAy0i9l1t0Tt3++nSt1g2qY
         20svnmPpr6V0rIB76Anz7aFBNI5aSESsOc8QHhkAzixBl0wsg8Qtk0INxVI3kjCMqVxG
         J1PIhSZSsH6dOe3McUuKQR+S/uQKCw4B/DYs9GK5DDhBb7Q1GSTVsmwLV+sb69pF3mk4
         +0+ZYBsRpT8+tkARDLBeNAZUoIud2LhXqLnueTVqfUczW8n69f5aKVOJ+EWKZ5JGWOus
         ti+dr+aSXBwXri82QWFTeMs3+IFtokZGM6xt7kabp1CT9aqsA+zDDzs1FbzPXrbAoOxD
         Cg6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
        fh=1+CUbKK/Rl493zb9L2Qx2TluJRJuiYZDv6jgMaXoR/M=;
        b=iTXn5nZbwFrK0wROZBGEPjb5zT+Ni3UtpYiHeVl50+iACFprjklsQ0B8SVj7PGg4fd
         /YqMNliaDPnCHffDPQViAty33n0AS4o/4Ql1CPPal4hX+IodMBN1rvSvDGwK4X86RLkh
         ELKZ1BVvUvw4WQ2QJDUbsep6rs4hlHuNua1zzMv0SZjKEQZCZ/G6xvqMPySR5XU2/4aj
         i8Ux6Rli5Azmv8A9kDBzJLgEjPgy680SQFle7uxOT89tU7VqjAo5WhzjU5CpMKwbCamR
         lgEDTr9uapWoEw9rKws4nWZgW7k8WNYSK5Fw3q/y6NpzIGsD11YbbwC3tRJh4lUBj9lw
         jLJw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059258; x=1798664058; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
        b=dPmNn8+86klwzT2TW5wFy8YBnfzsIhcq6+bdH1OxWDvyqAO8feXGaASd61SgyHFzrx
         2OtNwmgVpkap0u9V2QgTWT7u+ej3V9k+xqD/M5Aw93GSLWzZAHgT2SY56E61McFsaBX4
         yx80nIW9T+6QTrk4Xrt23SI1d8nTD9ZG9ldFTzbaUpIYkzcWr6SUqx39cpNOx1aUWqra
         0KZ+3VDwU5XmGx0K8egC+qZE+7dW4CG9m17zKcJnvLWmVpKAMNv5Jx6cgnqDtTdDWFWy
         D9X+od2VcoRNmWtPvkK/R6wo1oJjxyhuWI8C14y+u1Y+CLLVA/XrTtNlyt1yYyWM2aUw
         g7MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059258; x=1798664058;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
        b=BWkKhijMkD893jjWMg0X5rRprdn8cV3nwRGTHqF18zM+AYUy/VRCEAtlVfRupmnrQ7
         Xa2xAZvLqFl8gfNja6C72Whi+2ZF1Sj2pQxWVVUDiyMckfrPxpH/A3L9MGGST/5oiWuQ
         xqum+6syFPUM+TkdiwZ/cBlOcbzXaByFrzbORIflo3DHaMLjHF2rpUA9YtPJPRNgbvkz
         Gmw3D6smEY0xmVMWb25h/jCRgFFoH088L19n8jTOOs1858iUjxpy2wpONWCTZJMoT7YR
         UHpfsWF+/CoP/hdVx3YmP1h/BxFWczv1/X6ZAZ/dmPnsfXoouuaStQbSKaVZbrOTyyHE
         J4Sg==
X-Forwarded-Encrypted: i=1; AL+hErFXsKdNBt/dxuc2N/FEoJII8raXHsBOXo1Bhn4h2OHmJEQUSpVaihk9isacxYdkrFimD+9oA4RD7A==@kvack.org
X-Gm-Message-State: AB4q+uFeAQ7SY6wyUccF9z3YAZ2TNAA+MjuL9DoVrBqK7H/AMazZvz0r
	OjLv+FMCnJaaB8FoRxL9VCSCboMupHxWoHYsaZNMepC1+z2hENEvvMb3IvVD/cyOl9clVCa4NfY
	Av9Dn5ZvHHtVhrEnn3Vi4i/bahakbFRA=
X-Gm-Gg: AZFdTZffwYlZysPlbzXxWF3KqT4zOYT48zBPdTJkll4WpEh29ZWIxBTyAWlcYcM5LgN
	FXFbmyvRLBBYBIaKkQKY3ApZj4CAKKty2lG7+yulDtAGBOKzgoq/0JeXNTx6AR3HiLPh+5rjYm2
	dcQzP/MKHAPghnoYj1Wga0bj+Rwimd14LQ4W6bWMgmp5ib1zcAsrAJPCq0xHDX6ohZQZK0w56d1
	xALnjkAKDoFe/qHBFxZVI8qWeFzwFtnq3/Kr9G9JIIommg/PcVnaAzkMKVyMRnPyxPZCg7vHUiW
	gi+436W355URdSjQT1AM7joj3gZ4qOB9vIc7vbT3RVQu6dvhcIapAN5wR5l76RjkTuFDYsfYAjp
	3gv9uiYqy3e7Uu7m1fzqNFnzH1KLkQkvwjSorB072H8O53hHRkFhZXDqE
X-Received: by 2002:a05:693c:2d8a:b0:38a:c23c:300b with SMTP id
 5a478bee46e88-38b27aa673amr9245508eec.24.1798059258207; Wed, 23 Dec 2026
 12:54:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKUCg-YXscUjKwuYsn53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com>
 <75jst44qcdxjwmb7j33v4lo4p4sqexsqat6kjzvtrqarm2pkfb@kfatstdrlp4b>
In-Reply-To: <75jst44qcdxjwmb7j33v4lo4p4sqexsqat6kjzvtrqarm2pkfb@kfatstdrlp4b>
From: Francesco Francesco <francesco149@gmail.com>
Date: Wed, 23 Dec 2026 21:54:06 +0100
X-Gm-Features: Aa3M54ozTiLLWXOokCnFdebPD_HPsGvxxdXxJ-n3nUQbbaP-ZSz85OKSkbH3Bow
Message-ID: <CAKUCg-ZYi61BsH-C8Oqd43pqx=gm3zkwNsxSeGfmkoDznn6hGw@mail.gmail.com>
Subject: Re: [BUG] fs/proc/task_mmu: clear_refs loses soft-dirty tracking of a
 page under migration Attachments: clear_refs_migrate.c, fix.diff
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, Tal Zussman <tz2294@columbia.edu>, 
	Paul Gofman <pgofman@codeweavers.com>, Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 6yyr5hjrki9dbutfim6s8e6rzbm5b563
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B57D910006D
X-Rspamd-Server: rspam07
X-HE-Tag: 1798059259-158101
X-HE-Meta: U2FsdGVkX19JdWnhL0srkJQ8kJtyQzxI8P63RR5eE/hPYa1MasJ2+dwHcrpl4ncDzhLRfRNaK4hNT+cbX/cKKV2rkLEOwYLl9INQWF+/tycg3BMbr+p+OF0C4/YZoa25+n/IfnU+yiSj4Ej2nIs18KAXMMBaZMBNjFZXDvuq2bdDCYUvEGOAbfpwTdhYr9xCHwz4Xsyov1EPD2oJ9lfR3s4yZWKNyJlBTIknWdwvoxS/1GWNXW4xLTswqtfsx4tOU9+AFJ3D+JQ5Jf/iOhX808PUuJVL3u0SBULMrblW6sjeZ3ZbNhIP5jcAeD2MXFPPuCeMzV8yI745mJkasLUhVbd7w8sYpBA88aEajpSrcGpSwaZhvIH0j4PRdtAYqrrfuYQPomCCtw4O0d4YilMHDTvqs7OtEvE0bZ87IaamDWd8EITRJ5EHw9iwwKkCD4Gc/I5w5F7sYMLJiWMP4F2DOFSzpr4H0HL1YkpsohaQ/1NfFXrTT2MEGOonmNbKjt85joMfCC6IU6fSjrIMTOcR3ZCSChavLR0x6pfsVU9WALudrvrAxAlbj+16bvrEnUPDNxxMXByrypJo3eEz7CNJn3WPzKuzTIprgoqVYk9g4gguZLqDvSTXpdqN36G0AGH5E1qUcF3jOojTris0a1+Am04a2Sug16+r1LH/rOre5aOy3dhnqh5sJXCtSpRS2J7nJ1/W4KDuzI93JKoKvoP5xwchklRoJ33lZ36PJ6YAZwwCTwCRE8CT3f8KuIkxAJl0KkzEf8ibwhHMyh/d9kRgNWc+Eal3r5zWDLlIoCp5FWn0wYiq6utuWIN9XRH1/EC7N/Er5RllUqsbW5i/Z3yLE4Cg/nz3wqzTWSqWtRy1jpFoN9HGSXKWCDCaBKJfZyWxA3TThyZNsb9fiy4o4Or0G3NZuBZ5mJ02pk+Ar4P6Ovns1iS4l22on4llSela1U7YbRjREGLM2pVVAuD0v24
 GBNFiyEW
 pWrgWhEAQrdBO33iwQl1LwPjTdKF/3kBZE8uk/IXvEaa48vCHmzgriacu2PCVicjiSFOLcMswGdPQynBgquFtU+VfDQzghmUSK5GIF5N59tn5JSA4kOejshLR+NMNddQIjRkPYeOuYjR4oDmkQSG6Gf2UzOna+6hHrSsK4sKel+lDkt/3jIxoVJjNJNIFkpQ/nMGv1HxKwLRF/2ejzdb3iB3ZihECmPfmMYDZhKNt3JNz6V+cCU/9XsxFsO64B9l1LyMvr3RSShWzmwkJMu0eBSMOX1s4/hVzlHKtjATRNYgsckgD/dR93NUB6gIrZDacN7bVIasHiFAJa7x9VrRW/oDBWDX5LascJZpshXb+KzrmaopvWso67/ZabALIM9XhcuzMm9kojbyAfIsI3FxPdX0sfsy5ufkTokc4ni7GU+k0iyyTizZqdFroVcoBVcxPJtMABw+G28we4QkjjUoS5PIPkdtFdpisMRt7h1py2wXc94FpKb+LWxo/gwxWFdCX9rGjIej/dL37uXSsBRaG6sVbR9ovh7yegVjc4ZpITCSt1McPuMoP0fOk8kK8rV7h4HKMKnaPHDS46CQvLN2qoKQF1OJUyCzDo9opRBF4evcyOaQO8c78p1QZ5EsjPB8QAn7Cj9t3Mu/nnpPVx6wkrJ05ldws6SRewTwHqaoDIsmEZWwbf2+9rRrS6w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, thanks for taking the time to read the report. Since I have zero
experience contributing to the kernel, I'm sure it'll be in better
hands as a Reported-by. If the team is aware if the bug, that's what
matters to me.

