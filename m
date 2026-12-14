Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26216606A689
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 01:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnseeRcc
Received: by kanga.kvack.org (Postfix)
	id A025C6B00EF; Sun, 13 Dec 2026 20:16:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9ABBB6B05B1; Sun, 13 Dec 2026 20:16:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89A146B05B2; Sun, 13 Dec 2026 20:16:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 69B9F6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:16:46 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 714B41C4390
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:45 +0000 (UTC)
X-FDA: 85540823970.26.AC88432
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id A15F140009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:43 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RnseeRcc;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797211003;
	b=o8+MpVdRM8sSW0KK2vfneFG7ggGSYiz1T4kadLaWIR32WA2n2ZeAocpWqjPx0dDLCUp32N
	c3vLIUrd6XQyFwGz1z0qj/+ynr29dgVE2bx/Vp207HXmxhgRJcuwwD3xS4UmXXJx3dMal9
	yn2K/RFkfmBhMXIGMEZOLhbrT0mGrII=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797211003;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lq8nl1W63+lLTJRCA8nsdbISOSA18q304OBixvHi2MQ=;
	b=wHT5sdyLiwH9jdBi0dJxEMeEqjEUT9LbcQGOXitMEm2loNCb0xw96JCe1FcARCFX/Nwobi
	1drYIqgxZR4uUrelrVApUK9suR+VvsGG6FwS5J6dlPdoaQxDRSnkeryZ24XQXBf55nFHKW
	hjC1ovqBh4C7whbCt69FQHLvaGNoBD8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RnseeRcc;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DE0326014A;
	Mon, 14 Dec 2026 01:16:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED21E1F00936;
	Mon, 14 Dec 2026 01:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211002;
	bh=Lq8nl1W63+lLTJRCA8nsdbISOSA18q304OBixvHi2MQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=RnseeRccKMmAky+bFGyaz1u5VJOzClRc4xzaNCEJnPzs2cOQ8HG7R4e4WgfwQ5epC
	 2iElkJVTY2l46lNpfHH0DLZHNuYOSRktslbszDvpuTzU/GBzdyRFAGwL5XO4yKo9eH
	 on5d302kqfVVLUkQbmF9yU92ORx95ZgWBP3HUnT5U57uNsNzeaTWfUT3VdWwhgUVMl
	 b7lqAGHO0Mx6xhR/YVCcDgXo3L8fQEFt6X+VE6vivKosC0Cp+eL6bYyVi+v1yRqLmC
	 3B7EIin6V3BNqSk/ZR23q20YV6dTKf+3ClTKrZMHDLoYJ4HqEeu0DrLso68jURNBFq
	 54dikErNw/YKA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 01/18] liveupdate: Remove the list of steps from
 luo_preserve_file()'s comment
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-2-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-2-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099442.2127881.12489286903798784475.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=454; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=gt//gR4lzUHYV7PBUqP6IUdw6ngralHYzR+MVWCBplM=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N0/93P4EPUwU6LQ/v298ML8kJL4RM77hl7J
 fBd/WeNnhuJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdAAKCRC7dyhM23N6
 3q9mD/0cJBt4uUmY46EMdNHI3zOrqlaGe+EnnyeXX6Rupp7n8pp83QPqLvR66CiwIzNWKrXCv9W
 T6Bi4F3S/4O97oWTgjEbnZ1lhPVtIrJCyXHJvcUb1rLeXbp/DmQvkKJF5pTALFEZEJ1JtUgTXWA
 ssAKH+98dvBd8F/aGpwnYT8kq7G8k0tab3GltlC4+KQP1jAb+kuDO6N/td7WeG9e7z29Q+QbMhg
 zBeK20pNxUvUOCGprUSP1EaJw0cyZIMnKqXsn6aeCtO04BX1tc3mQUJzr99w65WaaP7Zmwy2oum
 X78r9H9+fEpsKDikSFp/4SOOgAqpvcZ8jGRHs3K4hVRcMNtkTVQ4wAls3oUTQufu40q2k9ONUSi
 mWwcCwojT8AnDP2Jba7f7pF8pTqqwHMTdNuX/UK0fXcaEI0gbpLZuo2fN8XtTuvs9rEqhnV/lf1
 dHlHR4L8ENOtDWCKdPihQ7nHjqoim8qCk0cSKYWiQCN3NTBLe/fPIJIDFvbTO2W8srUAA8j1Hlt
 hBI6Q4hLUnCHEm8xCGbJuqGZhBZpITeu5/kHse9dt3aKLg/J84r8H4S8bJIf2NIITzlcpnP5jQh
 39HrcbNdqdd3YpkeWPXduW5P3jTWLNrBwjzsRFxS8we0qC3Lvp7rFSZUEcO308rzrF3cu02U1xf
 NyyFSYHZ5W3/9mg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A15F140009
X-Rspam-User:
X-Stat-Signature: gqayjgupd6qzr87g1qaabweximymks1u
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797211003-142427
X-HE-Meta: U2FsdGVkX19zckMBabmuaLGawx7TAAIWy63gxF4YYHXE9LPraCeihllYMsJy5JQyFCBpYseA49CynIwosANydrFgGXz1vAKerpmfdSQz5a/OO2wS7OidyQpXcAu6TkXOyUNnCGgROI+iHWUsN2vkf9P900bk/SL1CTH4sPnYuqoLfi1LNtZ57Jok205bBY2iCAM8xxcR64UDDP8kQ4DT9LazrQOV7hiBJQ+rmFBJBRv6z9mKTRzLcHwBR84f/5gOT6OEzTu9c9gRkWX+9FG2SLr2K6+8iYOpB5OCyJn+APQRQW+XTMpujA+G1rlwq34a1JlPIbsgjc+jsyP/COcB3lNyrrVJNZ6pmrCWWwMaek5niCHTNJODLmrjbZUz2D2/uWtkMZJzSf201O7AANPfE4nf2rEBOXLJ0Amv+xBPsvLkfln4fj2B5pE7DmztnYDSPSzkf+B5qJtbFVyyLFFjla1r8Ff5kLFxXsvgiLbg167gW+Nbfo0b42l+z5wdBTxoGZ/RbK0vjIGs+ueObNmwSq3lGyevQoa+1NQSDH5OhuUQNjZ7Y2vKadaPBK/Ii1Qy18jjnDYsvxZp5p8afgDYButQs2ad1tBrmfRCNaSTplNNEucPp180kgwIkVjCe5ZD6Xl1zoXtHp7d01Crf9ugqjq5rFFSSikbLc73yGpXwf5gjdR92IYHUGF7fVvck8vHm63Plv5yeFiNXYwJ2alzSD/7sV4CnJFnafA56L82OgHuq2c+B+EAOeEAU56tLCWgUHQgp42Lt0mfVF1mwhydGAjvyGckvm6zvAbKYQJEzxLOuPdnh9VaZsLTiU0JZzAouhYF2yXBTX/NRHzOVbokNStWV8DoZj3oWHcBfvkcb/LYIhE/r/3cK0Llf+S/D32WsZG7PVAPJaUeXLzsEufssBZKeg4v2EJeALBccpMqCUDk/E0YKL/BOw2Crcmt4+YJK7CwWpxmXRDlISbHb2m
 Y7i/JAzD
 ni5TslFn8llRMzqgKVvkgKXdEpa6W91rys83ZomyaP5qsS67RAITB/qt8pOobfK++He9XRbh/9e1mYpzPHL761F31OIlVYUhWiI5RuJ3EqUMrtPr9rUE3NQ3/zfgpeqYo7NmYqd5mkG1Gm9TlTeU8mMH1Jfn0CKnSBMYR9DGIaiuMBRyXSRH9IM6WxHml2fW/aHGx4JP/PpMW4AgtMmiVyQFjbBI+fBULWLNh0PEvuOVk6DelULyqeWff+30ape9QovTr73cbOD8PM4t9O0+jYR0jqIRZkJTHU6fhDCYmKsIWhIRJyb8Rj2+TDMxdPGFHtnI/KlboJKhNVNLhOh2fyf1Q46UhjxaqfNQwd5KOs0mnO1ZI624p3tnv49h84f0/MbBCnFLFx6qAPap6ejExq5OVhuNG++vfbFsvtAB9dG6kt1ZqXbc/Br6A2japYWB1bBZMC+dUPYSVFPqJWDMYitxuvbnlOt7BFUu7UwxbSrNkd9f0yyiq1tkT7ADFsFG0ccDYWohPqtxSDpF4WRnu5uYyzCbyinbOh89B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 23:39:06 +0000, David Matlack <dmatlack@google.com> wrote:
> Remove the numbered list of steps from the kernel-doc comment of
> luo_preserve_file(), along with the sentence that introduces it, which
> repeats the first sentence of the previous paragraph.
> 
> The list only restates what the code does, and goes stale whenever the
> code changes.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


