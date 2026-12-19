Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F954606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 00:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VQtY3aFb
Received: by kanga.kvack.org (Postfix)
	id DBE156B05B0; Fri, 18 Dec 2026 19:06:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D96996B05B2; Fri, 18 Dec 2026 19:06:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAC7E6B05B3; Fri, 18 Dec 2026 19:06:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B018F6B05B0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:06:51 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7DA39409B1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 00:06:49 +0000 (UTC)
X-FDA: 85558791738.27.C7FF2C1
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf15.hostedemail.com (Postfix) with ESMTP id 95E0CA0003
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 00:06:47 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=VQtY3aFb;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of vipinsh@google.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=vipinsh@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797638807;
	b=5MYIcDCbUPP+3mUKC3So4XlLec4S0/JhCbNsHemTOR2t2UrVky/iXuuoVsXihjiUxqhVGd
	muTgYJZ5cuyyKifsG5PQXhmiamf0h20gIx1rwVVwKzJUnRdYZm60lkCX6cibWnHxdbIqlv
	ekaM5q8Fni82dmnsRFjSwyWCTRIiCqU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797638807;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
	b=U9OsEzGckObM9Nhwe9zZsR6cUE3bZA27iFNrtMAeybzwllnk6YK8xYvn4cl+e1wI0mhHNg
	3PsieJqsmwzFXQB8ROJi4y7ICh5Jf4S+yS2uT1D77EGv2vj/cdECs4ayBmlDg13LB+8ZLx
	G/myjskdpyugfP3DObBykVWdia2jxF4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=VQtY3aFb;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of vipinsh@google.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=vipinsh@google.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f048bc09d7so30065ad.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638806; x=1798243606; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=VQtY3aFbh7TojhJaq+5ztEz78Y+DlqS3OK/dWLJebj4TxlWzUWpsK2q/KZPJ0lhZ1o
         SbW7yYtsOzTnGK89K5A4qyUSNyyPcJVzTlnWJndFIm/pwWacWLGX23PiRrS63tbbQURM
         hd3iNTLE/plZlOCG4bb/EY6dAkAhkd1e9AT8kEHI2b0TeqVkvPe+zA3jGHfr0fvoCTY+
         YXtko91t6TXSzJr31mQo/n/TtzNW2zGWAN1j4Qhw/Se8vdmXaLVCqM4mmCAhjOgQHLWZ
         VjlupgSDgyDf8rBHudGHebsbndSoFQzupgYzJOMk33UZXFBVJMpU2N30IIiDRfhNxYd6
         +sgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638806; x=1798243606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/hjmJ2KMcjSmpgGJov4UNhYOEpLGZivmyLZFUPhoQg=;
        b=j88JxHiCTSqSDntCa5StfeQ4Vi9no2hUlbUMgKH2QX4vDHHO2SHJYpPjBErnOtLYDa
         68cFdoirc4zearnZ6OkOwDo6y8ccP0RQlW/e36TQJPPM9vyiVW4o8gD6C6xz8gK0GBHh
         2L1qWpy6DP+VknY1eohhYYiJ6NOBNF42gryyZ3ayp2Zv5l+7IQz5bEqdJt1QgJIazee5
         omsPDCiD64OOTiCUaRG+8ScvLyrbc6IZe94ovHJ4CI1b1T+eVfWwrkwZLohHlWqrZNDz
         LXuor0vTZrj745BsC2GO+9pVCTCwFlaiivKS5pSsB1iYo+5wn5v08rswOo1NhkW9Yd76
         pCFw==
X-Forwarded-Encrypted: i=1; AL+hErHcQDC+a+QuHqCF/3+cQ4vPNPSm9KASo8+xsuJFi+M9/erkj3aL3gc+7at8O1vfwz7bvDYHXSGNDg==@kvack.org
X-Gm-Message-State: AB4q+uFIrEE3XsB+3ABZRB/qdKZjqNVWTpA/OrhWvPNTlVuE+E8ehbGW
	0XhQSUrGnYDSOVNOFToqBtAzXsVWtccbUWzKjdiKo6rUDRtgMfhO3gn31gziORqB+A==
X-Gm-Gg: AZFdTZdV83gs1LW1VFOzSOBlvujCpMDJXeHQi/yhlVe08cJFzg4MxD89MBY/2N2DAUS
	dzGoApIgZ8uYTkHyOVk7D671MNppsIN8E+zoMSVgnvrVR35bMS2qdERCdueCzowBBw2MOdbC+lp
	dL7WWC45NudP7GqQ5lIMdzG2EPiRFNgG3FzhU3f+udcYuiMj+BRY0SLS8+Yr0tmOZ5fC/ncKO+y
	1rcKCjDq6ynIQWbTAPMLBZvhML734tB3Jf4YQNUN72v1lbhNeH8/Spaak/pIMV+mG9QGM4m/yo2
	oz2biMY7mPUVwKYTlQqKal/422UgjCTQ7qICA/vTSdWrOEWGdec61gwzXcXQGIOYjbBwRfZth+C
	1EEQjQblne3g8mEgMfAzZ4gyTyrOfCfFQNnmJL3okgSsv5vWI7TlQfyAIaszUaMSNavEr8ZeGV1
	nNz81CD7EnFwKZMKPLsgjLUSLUykZqGKhjU54wXv456X1Cq9s2OaQxrrrLYzChRUtrF/kk/IZ6P
	DstkX+lnU0t8381Nxom6yEo8lGEB/9ZRBegooBBqHOSuHFATTG0RntwP5z69oLXbfUTxmNXaS3F
	5/6XgzdnRa3JlSF7ja2qXLO5gAZ4Ip1Ou+olYQFKQDHITrLsbbTia9qsz6LpL9MrGRPZK4cPS1D
	NnNh1JlYrdPqz
X-Received: by 2002:a17:902:ef09:b0:2f1:b88d:c4a7 with SMTP id d9443c01a7336-2f5858606a3mr943815ad.33.1797638805966;
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm337062a91.7.2026.12.18.16.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:06:45 -0800 (PST)
Date: Fri, 18 Dec 2026 16:06:42 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
Message-ID: <20261219000622.GA2160699.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-4-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-4-dmatlack@google.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 95E0CA0003
X-Stat-Signature: amxck1ftcdtdwd16dbiyf4tchc9ju83r
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797638807-863470
X-HE-Meta: U2FsdGVkX1/mcUjdh53JjmP6PynGgLVcy3uxE23MlK2k5DROfHIsEW0H24pfiF7dFX5ApoFifpabZz0hQ0knVBYHJEkQGk+FenQSlUYu1YkCl1MuAUerDNYgFDLaHugDIoKMxRoWGOnamLBk8x6t6tCCtflW3QVtwaFiDY3jgfaJX5idwucn4o7g+coU/WhHhUDgZ/S0bRWWFeCLeP+shzgcGW2Obw17Z4AJIUWjsmLzlUPa92lKTbVDRfd9lOJTWTmONpsRt+bqJvZSPKMnkWbTGSKKcMoycthhUricTfaIybmRWEiMSqHdfRQWetlbL1dKOAHCC4/q8NpIyVaUCkpYAGLvZ8JveRkdJpAlTd3QpXbp9IQqzq1TJoRmjEXcUOiLI+w4B4L9SGIKNL0iIkcRa3Dfxb7CfZwKaC1+FhL4Vd+kQjC3opohTZUzqUNQg+7nCqWKk1TSYHFpr+4jOFn2dc6qW00Fa5ZyyPeeqCsV/ChELkZLT1959n5F8oDH1t6xkrIJugUMrmnRp3yxfyIT0QPz4E6p213W9AEiog5j2xXuX9+OBmABmOWhuQJIU62iDSIiNRX2AzrLuialZ80BXK8day6WeQdNeUTQxl1IxPEhC2W18Ia3lJNXvh5F8i27V+bE4GkQ9kUm8gV+LuXzmHzgIKIO2e1M0PKm+/CAaTvJMV+7jaYLrMh+fro7uLgWOxuIajF3KNRpBZPs6y4sZLx4VJcbcg/bNvxz5t/uPb3xD3t8QPEOrUNG9PPsUu0TCywyiywVOcquWKH6oUkpLt66xYZJ6JzUPSDgxt5hlUAvwlP00w7/FazxFOAyRnqpPBic/i5aiQraETJuDH40MrNOZQZB2vqBsI5IuPzle5/odA5f7nzc48c6pB7pEYyEqfu5lvHnMIZZPlMT+bUGaoRn0l1Bw2f/TB8Dlxmcc740oveDxFSDB9iyCqpcnWh7p1zhKnXYAbSI3WE
 hTIc0k2l
 hV7XnAcHLA2Q93DT2geahaHZocHijBVDOy9Abs3NoTp2LiUJqzYV3XgQRgBeOHN+JTu54cAPnjDokEjyoJxMk+G+o1dM1n26lrj83g3hoYs12YJAmG51G6jqNU3PfDWs1E/naR2106pGYlA5kfwHVPnaNiiabIeUKRHzK5thmY0R328NDxHPHCUD7x3JBsHup9H7Kju3vYuvgGCRDZre8mX1qB8yaRT5O4BObMIrB+MnpU41Mjbt2rRTOYBAgyePiGrKPNWtQI6JcbXK5u7Fl9+KxfDnxqG6qVGX5ZLUSOu14gLcoJDnKeP39YrtXpFJj/T7DC/mkkjZI2BK0aCXRbU7TRO06UG6qYlg7MYbY3G0TGu3UV0SQkFDdl7lzgEWQDNla2zlAa94EEJN+IOG3avUkFQKfYfWhtmt3mxxJgAPdaXdZ2nXHGDTljQvrm845nvR+p34q9Ovi7MPNvQIvYif1sdXTNX33PUgvFIK5ZqWGogVUvJJAFzyJubjBkBJQVyK+qXbwyd49C5UQXw8f6NAhTAPeCl6Tg8WGWGXTa+6KL0JGNBj2fDx7vjGQdnA5pfoRw2e2Arr5ZROGTkxopDWk3MGMlSqDkE4nsOnXujc9wpYF9ZVBlum9+A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 21:53:49 +0000, David Matlack wrote:
> Read the configuration space header saved by the PCI core with
> pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
> instead of reading pci_dev.saved_config_space[] directly.
>
> The PCI core is changing how it stores a device's saved configuration
> space, and saved_config_space[] is going away.
>
> No functional change intended.
>
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Vipin Sharma <vipinsh@google.com>

