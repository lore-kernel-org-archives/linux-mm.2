Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00EAB606A685
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 05:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DbTAo9CD
Received: by kanga.kvack.org (Postfix)
	id BF1F46B00EF; Mon, 28 Dec 2026 00:29:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA2556B05B0; Mon, 28 Dec 2026 00:29:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB91C6B05B2; Mon, 28 Dec 2026 00:29:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7E2B96B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 00:29:15 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D103C1C3103
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 05:29:14 +0000 (UTC)
X-FDA: 85592263428.21.B964BF1
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3D2A81C0004
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 05:29:11 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=DbTAo9CD;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf20.hostedemail.com: domain of yi1.lai@intel.com designates 198.175.65.11 as permitted sender) smtp.mailfrom=yi1.lai@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798435752;
	b=yByLXunh2hypL55yCayAMKqU/VGN+8AckeLWykkbGLnD7kmVLCvAYMtAYb1J+4JbKvTNrn
	IbihA/LM85+0WnRfFZO+tdVdqpwOoBamp/1of+kSmsmFpRfwyePPh4dWkATz1xuEqbtwPf
	yGXZTKFaaFvNi2SmuSVaImBNQGtWiSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798435752;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=m1s1znj7pFApgve5oAXZW5fz/2L7IOVu3LY9XejhKg8=;
	b=xNnHLK1vz//yYJC2SAy1zeziWylkqwEbySjks9kxR0gwYTjrsj7e7JtyeHH7eN7NlJf8/7
	7IRSgBEUhJPD+KNtKa6uHai8eSo42SFpWU+YLvMMqnyQ0Yx4m6E6KH5Z4CDrNxBDbn2aFR
	P8DAzRA5ARQiiL6sk0qozepPrMWFRKU=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=DbTAo9CD;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf20.hostedemail.com: domain of yi1.lai@intel.com designates 198.175.65.11 as permitted sender) smtp.mailfrom=yi1.lai@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798435752; x=1829971752;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=m1s1znj7pFApgve5oAXZW5fz/2L7IOVu3LY9XejhKg8=;
  b=DbTAo9CDvmb9mMkcKrjifdLvY0Vz81+Fb5Cz45gZMex2JYtbUm7b5CYr
   JZG/2O11uTAGIhCBDxKUnRThUD1Rq+MX66ZkCY3s6uuGqST+dHfPrDDmY
   xfXgk2+ZeMAhKPTWNGfnqUo34Q08MmNqhpXg5Ipi38LuyA+2DFOfZwCYx
   niTDn4TmsK4TF9vH3XKJjwizyL3kXWZdtkN/tjPEfJp19P59w47Yzm5Cu
   pt2oIHo3YUPwEwz3HZqnij/GEsdqodiyw7+uKfHE6ITb2+Oqf9iBKggyV
   +LfRjV/wiObwJfjmYZ05qV4kHTLl8TI/eRLL2TuKnIv/SrkfpFxW8HFQ4
   A==;
X-CSE-ConnectionGUID: srU0DcU/SGmNvbcmfOi5og==
X-CSE-MsgGUID: OmoddTQCRd2HLmwdwCHUEA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7271952"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7271952"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 21:29:10 -0800
X-CSE-ConnectionGUID: uxOlKhjYQLuJZlswlPHWAw==
X-CSE-MsgGUID: r1+iwWUVQ8GATe3l/rObCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20151813"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 21:29:04 -0800
Date: Mon, 28 Dec 2026 13:29:01 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
	yi1.lai@intel.com
Subject: [linus:master] [mm/vma]  e59c9a971a:  vm-scalability.throughput
 14.2% regression
Message-ID: <20261228114338.f135a93c-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: odgf614huskq144dd1sxx9tzf8rt8gmx
X-Rspamd-Queue-Id: 3D2A81C0004
X-HE-Tag: 1798435751-331149
X-HE-Meta: U2FsdGVkX1+y1cvF4dButcEacEBivaQOcuLZNNuTH/5TSGMiziY2NhgKsjlIowJ0N5LlZX51h1lq0cb98I6afHeVES3hlavlyaysS0dlW/zJaOCOIZqhYT9zjHEZJcwD8lIOQ/ib928z6SC6r7buhar5S/mc4Wlf1HjDynw5nWWX77+7v4CjGPPuRt+/o4gxltprWIXe7VTmHb+lMai0nvQ848xXl8TbmdHXm4djGz7/j3S2EsOF3amX5GnHSqelWl2USPnraCs/XMRwQqoeXdOd8tGHZfCHJF6ghifOzX4R1PeC6huEeozawd96GCv0ofsotE/fYcYpEpmcY7YQ/wZYuVsDw/9kWl6PL255fNFVXuuW1ejL3wESJb7uCMK9iKOwhQzM1l1+bot4+NLH4w20tcDN2+gR0P3HQTDIX7obuZHHujGCfnAS2BH6e+EUXi/JTKFEElRZvRrIDO0NhXUuzKrbKkUSTnh6alNXcOV/DTI2IKUKbiELyT8SH21IYUdFMNlfXtEOvPz7OzgjejCUZbDj7x3pvjBNKG+fQfmvLCmzwJdo4FiYhtU/jJmWbYNT4yeWMbkmtpB8z4wPVDb+0mkG+E5RA+BZpbeE/TnDXEdWl0pQPJDyf2xjTFCanzSSIVmgSChHslVn7rKgE5CbwPO+yv3XrjYmpImS97KK7FdQJnk8Bymbu2n+dT+Pfvo6SpqyLOT1vYWMcA9d2FgfN2bmcQE7lfAiZXVEzGSWtwQ3ECnvE/iNgBy90wE+JcwtBsNlgjzbKBYAxSRFgUxgledhuapptoRmmPctzicPrlCvJm4tKP2aNuAGeelp73inWOfRU74eR/Ebxnbd8AL7vErRKqvD5wK3W1m+DFCUGm5o8z0YJ2isc/S1dNiVLH5pO+AUJpaPyfbZ0w//tXSoedBKifHvOFu9UtotqtGio1lw+JRZFymMhBSeRgw9sQVo4ze4tvnXcL5s6MX
 IUaJVyJi
 6XNc2L1sg1GLuXDmWM3DuFm5IZu2NGU/tD99yOKhe/Qtj8rdOiVIEpLMBqzYEBzETOl5s2JXvshZR6HmJgz7WNQiGR/rMmiUdSx7lZKv3Pwqw9Df6F2mmfa+pj3mvjRw+5dKzFs61zph90mVEZ06q3/6aDGjceu7szATXJOepycvRJwofZtWg9j/o4hgRY3Rtfjul3CZFOBV27s8Tu8XxAv89r/7fKP/TezWhPteMXWi4aYb4Su/mCjXS9kJjFobB1oPTNa5hBiTPmLYhnyOfT1+gM2MoAApPxHrPbhkxJmP/xVE1G97VmupNKTeXlgJlEHMGO+/dVqzND2v+mhrNwEj3KIEk3nAGbcyCCTtno2VB9sDgicyCpd/tRspUcKTJp5nVJj5kN7NW9jBVbFmkCvuqVlBViZNQUpuPX/Wy0MU94qrF9/2kYeNvpveFk+I3C0vlgntM7nUPYQjvsNmJmG8QRihfGi8ym/ASFbGC5QjeCeHyarPwqWK8Vyys/k0chsj0mB9YT1UQ5OQyDU06oSuTD317ZVIN3PGkgrJx6hgBOVEu+0WQVZheQxUqep2AZopw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Hello,

kernel test robot noticed a 14.2% regression of vm-scalability.throughput on:


commit: e59c9a971a9f4924b54e8abad3f5395c389f3f0f ("mm/vma: make MAP_PRIVATE-mapped /dev/zero mappings truly anonymous") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

testcase: vm-scalability
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 512 threads 4 sockets Intel(R) Xeon(R) 6768P  CPU @ 2.4GHz (Granite Rapids) with 128G memory
parameters:

	runtime: 300s
	test: anon-r-rand-mt
	cpufreq_governor: performance


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261228114338.f135a93c-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261228/20261228114338.f135a93c-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/rootfs/runtime/tbox_group/test/testcase:
  gcc-14/performance/x86_64-rhel-9.4/debian-13-x86_64-20250902.cgz/300s/lkp-gnr-4sp2/anon-r-rand-mt/vm-scalability

commit: 
  fe73aa910e ("mm/vma: only permit MAP_PRIVATE /dev/zero to be mapped anonymous")
  e59c9a971a ("mm/vma: make MAP_PRIVATE-mapped /dev/zero mappings truly anonymous")

fe73aa910ea53ed5 e59c9a971a9f4924b54e8abad3f
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
    593545           -14.6%     506905        vm-scalability.median
 3.038e+08           -14.2%  2.608e+08        vm-scalability.throughput
     42639 ±  2%     +28.7%      54882 ±  8%  vm-scalability.time.involuntary_context_switches
     40776            +2.9%      41943        vm-scalability.time.percent_of_cpu_this_job_got
     56.87 ± 13%   +1906.2%       1140 ±  5%  vm-scalability.time.system_time
      7744            +3.2%       7989        vm-scalability.time.user_time
      2342 ±  7%     +29.4%       3030 ±  4%  vm-scalability.time.voluntary_context_switches


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


